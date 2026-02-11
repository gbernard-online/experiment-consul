#!/usr/bin/python3
#--------------------------------------------- ghislain.bernard@gmail.com ---------------------------------------------#

import json
import subprocess

#----------------------------------------------------------------------------------------------------------------------#

def main():
  inventory = {
    '_meta': {
      'hostvars': {}
    },
    'all': {
      'children': ['ungrouped']
    },
    'ungrouped': {
      'hosts': [],
      'vars': {
        'ansible_become_pass': '{{ ansible_user }}',
        'ansible_user': 'user'
      }
    }
  }

  ########################

  for name in [
      name for name in sorted(
        subprocess.run(
          ['docker', 'container', 'list', '--filter=network={}'.format('docker'), '--format={{.Names}}'],
          check=True,
          stdout=subprocess.PIPE).stdout.decode('utf-8').splitlines())
  ]:

    if name.startswith('consul-agent-'):
      inventory['ungrouped']['hosts'].append('{}.{}'.format(name, 'docker.lan'))

########################

  print(json.dumps(inventory))

if __name__ == '__main__':
  main()

#--------------------------------------------- ghislain.bernard@gmail.com ---------------------------------------------#
