#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Created on Fri Aug 21 13:24:52 2026

@author: sebastian
"""
import os


class Device:
    def __init__(self, name, params):
        self.name = name
        self.params = params
        
    def match_pcell(self):
        return()
            
    

pdk_folder = '/home/sebastian/proyectos/PLD/Layouts/toy_pdk/'
models = os.listdir(os.path.join(pdk_folder,'libs.tech', 'xschem'))
devices = []
for elem in models: # TODO: Recursively search subfolders
    if '.sym' in elem:
        devices.append(elem.split('.')[0])

path = '/home/sebastian/proyectos/PLD/Layouts/toy_pdk/libs.tech/'

cells = {'top':[]}

current_cell = 'top'

def parse_device(line):
    counter = 0
    for word in line: 
        counter+=1
        if word in devices:
            return(Device(word,line[counter::]))
        
def parse_subcircuit(line):
    for word in line:
        if word in subcircuitos.keys():
           for linea in subcircuitos[word]:
               parse_line(linea)

def parse_line(line):
    if line[0] == 'X': # Device Primitive
       words=line.split(' ')
       cells[current_cell].append(parse_device(words))
    elif line[0] == 'x': # Subcircuit
        words=line.split(' ')
        parse_subcircuit(words)
        return(None)
    


def find_subcircuits(file):
    sub = {}
    with open(file) as f:
        grouped = False
        for index,line in enumerate(f):
            line=line.rstrip()
            if not line:
               continue 
            if line[0] == '*':
                pass
            else:
                words = line.split(' ')
                if words[0] == '.subckt':
                    grouped = True
                    name = words[1]
                    sub[name] = []
                elif words[0] == '.ends':
                    grouped = False
                else:
                    if grouped:
                        sub[name].append(line)
    return(sub)
             
         
subcircuitos = find_subcircuits(path+'xschem/simulation/prueba.spice')

def parse_netlist(file):
    with open(file) as f:
        for line in f:
            line = line.rstrip()
            if not line:
                continue
            parse_line(line)
        
    return()

parse_netlist(path+'xschem/simulation/prueba.spice')