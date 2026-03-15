# 🔋 Transformer Efficiency Calculator (MATLAB)

![MATLAB](https://img.shields.io/badge/MATLAB-R2020%2B-orange)
![Domain](https://img.shields.io/badge/Domain-Power%20System%20Analysis-red)
![Type](https://img.shields.io/badge/Type-Transformer%20Performance-blue)
![Status](https://img.shields.io/badge/Status-Completed-brightgreen)
![License](https://img.shields.io/badge/License-MIT-lightgrey)

---

## 📌 Project Overview

The **Transformer Efficiency Calculator** is a MATLAB-based analytical tool developed to evaluate transformer performance under varying load conditions.

The program models constant iron (core) loss and load-dependent copper loss (I²R loss), calculates efficiency across a loading range of 0–150%, and determines the maximum efficiency condition numerically. It also generates efficiency and loss characteristic curves for clear performance visualization.

This project demonstrates practical implementation of transformer loss modeling and efficiency optimization techniques used in power system analysis.

---

## 🎯 Objectives

- Analyze transformer efficiency under varying load conditions  
- Model constant iron loss and variable copper loss  
- Validate maximum efficiency condition (Copper Loss = Iron Loss)  
- Calculate full-load efficiency  
- Generate efficiency vs load and loss comparison curves  

---

## ⚙️ Theoretical Background

### 🔹 Transformer Losses

A transformer has two main types of losses:

**1️⃣ Iron (Core) Loss**
- Constant  
- Depends on voltage and frequency  
- Includes hysteresis and eddy current losses  

**2️⃣ Copper Loss**
- Variable  
- Proportional to square of load current (I²R)  
- Increases with load  

---

### 🔹 Efficiency Formula

η = Output Power / (Output Power + Total Losses)

Where:

Output Power = Rated Power × Load × Power Factor  
Total Loss = Iron Loss + Copper Loss  

---

### 🔹 Maximum Efficiency Condition

Maximum efficiency occurs when:

Copper Loss = Iron Loss  

This condition is verified numerically in the program.

---

## 🖥️ Features

- User-defined transformer parameters  
- Load variation from 0 to 150%  
- Power factor consideration  
- Automatic maximum efficiency detection  
- Full-load efficiency calculation  
- Efficiency vs Load characteristic curve  
- Copper loss and Iron loss comparison plot  

---

## 📥 Inputs Required

- Rated Power (kVA)  
- Iron/Core Loss (kW)  
- Full Load Copper Loss (kW)  
- Load Power Factor  

---

## 📤 Outputs Generated

- Maximum Efficiency (%)  
- Load at Maximum Efficiency (p.u.)  
- Full-Load Efficiency (%)  
- Efficiency vs Load Graph  
- Copper Loss and Iron Loss Graph  

---

## 📊 Sample Input

Rated Power: 100 kVA  
Iron Loss: 1.5 kW  
Full Load Copper Loss: 2 kW  
Power Factor: 0.8  

---

## 📈 Expected Results

- Efficiency increases from light load  
- Maximum efficiency occurs around 0.8–0.95 p.u.  
- Efficiency slightly decreases at high load due to increased copper loss  
- Maximum efficiency approximately occurs when copper loss equals iron loss  

---

## 🛠️ Software Requirements

- MATLAB (R2020 or later recommended)  
- No additional toolboxes required  

---

## 🚀 How to Run

1. Open MATLAB  
2. Create a new script file (`transformer_efficiency.m`)  
3. Paste the MATLAB code  
4. Run the script  
5. Enter required inputs  
6. View numerical results and generated plots  

---

## 📚 Learning Outcomes

- Transformer loss modeling  
- Load-dependent efficiency analysis  
- Power factor impact on real output power  
- Maximum efficiency condition validation  
- MATLAB-based numerical simulation  
- Power system performance visualization  

---

## 🎓 Applications

- Transformer performance evaluation  
- Energy efficiency studies  
- Design optimization  
- Academic laboratory simulations  
- Power system planning and analysis  

---

## 📌 Resume Description

Developed a MATLAB-based Transformer Efficiency Analysis Tool incorporating load-dependent copper loss modeling, constant core loss, automatic maximum efficiency detection, and graphical performance visualization for power system evaluation.

---

## 👨‍💻 Author

**Rohan Vishwakarma**  
Electrical Engineering Student  

---
