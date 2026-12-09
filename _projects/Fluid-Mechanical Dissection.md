---
layout: project
title: "Fluid-Mechanical Dissection: Hydraulic Wheel Motor"
description: "MAE 3230 Fluid Mechanics final project"
technologies: [Mechanical Dissection, Hydraulic Motors, Fluid Mechanics]
image: assets/images/Fluids.webp
---

<div style="border:1px solid #ddd; border-radius:10px; padding:1rem 1.25rem; margin:1rem 0 1.5rem 0; background:#fafafa;">
  <h2 style="margin-top:0;">Project Navigation</h2>
  <ul style="margin-bottom:0;">
    <li><a href="#motor-dissection">Motor Dissection</a></li>
    <li><a href="#internal-flow">Internal Flow</a></li>
    <li><a href="#flow-and-performance">Flow and Performance</a></li>
    <li><a href="#comparison">Comparison</a></li>
  </ul>
</div>

**Team:** Davis Rattansvija, Gavin Sneyd, James Kurtis, James King, and Aryaman Roongta

For our fluid mechanics final project, we took apart a **Hydro-Gear HGM-E hydraulic wheel motor** to see how it converts hydraulic energy into shaft rotation. It is a fixed-displacement motor designed for **low-speed, high-torque** operation. An external pump supplies high-pressure oil, and the oil exits the motor at a lower pressure. The pressure difference produces torque at the output shaft.

---

## <a id="motor-dissection"></a>Motor Dissection

| Component | Role |
| --- | --- |
| Gearwheel set (geroler) | Forms oil-filled chambers between the inner star gear and the outer rollers. |
| Distributor plate | Provides fixed passages for oil to flow to and from the chambers. |
| Disc valve | Rotates in sync with the shaft and directs oil to the appropriate chambers. |
| Cardan shaft | Couples the gearwheel set to the output and keeps the valve in sync. |
| Motor shaft | Delivers rotational power to the load. |

---

## <a id="internal-flow"></a>Internal Flow

The chambers grow and shrink as the star gear moves. The rotating disc valve connects **growing chambers to the high-pressure inlet** and **shrinking chambers to the low-pressure outlet**. This timing lets the oil do more work as the chambers expand than it takes to push the oil out as they shrink.

The oil lubricates the motor and is modeled as approximately incompressible. Applying conservation of mass to one chamber gives the following volume balance.

**dV/dt = Qᵢₙ − Qₒᵤₜ**

Here, V is the chamber volume, and Qᵢₙ and Qₒᵤₜ are the flow rates into and out of the chamber. Oil crosses the chamber boundary through the valve openings. As a chamber grows, oil flows in to fill the added volume. As it shrinks, oil flows out.

---

## <a id="flow-and-performance"></a>Flow and Performance

### Reynolds Number at the Distributor Port

We used a flow rate of **40 L/min**, a port diameter of **0.6 in**, an oil density of **870 kg/m³**, and a dynamic viscosity of **0.031 Pa·s**. Dividing flow rate by port area gave a mean velocity of **3.66 m/s**. Using **Re = ρUD/μ**, we estimated a Reynolds number of **about 1,560**, which suggests laminar flow at the port under these conditions.

### Ideal Motor Performance

| Quantity | Equation | What it shows |
| --- | --- | --- |
| Shaft speed | N = Q / V<sub>d</sub> | More flow increases shaft speed. |
| Output torque | T = Δp V<sub>d</sub> / (2π) | A larger pressure difference increases torque. |
| Power | Δp Q = Tω | In the ideal model, hydraulic input power equals shaft output power. |

V<sub>d</sub> is the motor displacement per revolution, N is shaft speed in revolutions per unit time, Q is the inlet flow rate, Δp is the inlet-to-outlet pressure difference, and ω is the angular speed. The ideal equations neglect internal leakage and friction.

---

## <a id="comparison"></a>Comparison

A **hydraulic jack** uses pressurized oil to move a piston in a straight line. The wheel motor uses pressurized oil to turn a shaft continuously. A **turbine** extracts energy from fluid flowing past blades, while this motor uses a pressure difference across enclosed chambers to produce high torque at low speed.

## References

- [Toro technical documentation](https://www.toro.com/getpub/29739)
- [Hydro-Gear HGM-E Wheel Motor Service and Repair Manual](https://mymowerparts.com/pdf/Hydro-Gear-Transmission-Transaxle-Service-Repair-Manuals/HGM-10E%20HGM-15E%20HGM-18E%20HGM-24E%20LSHT%20Wheel%20Motor%20BLN-52198%20Hydro%20Gear%20Service%20and%20Repair%20Manual.pdf)