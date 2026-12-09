---
layout: project
title: "Hot Air Balloon as a Control System"
description: "MAE 3260 Final Group Work: Exploring a System of Interest Report"
technologies: [System Dynamics, MATLAB, Simulink, Feedback Control]
image: assets/images/balloon.webp
---

**Raina Abdul Kader, Dani Cheng, James Kurtis, Aryaman Roongta**

<div style="border:1px solid #ddd; border-radius:10px; padding:1rem 1.25rem; margin:1rem 0 1.5rem 0; background:#fafafa;">
  <h2 style="margin-top:0;">Project Navigation</h2>
  <ul style="margin-bottom:0;">
    <li><a href="#overall-physics">Overall Physics Behind a Hot Air Balloon</a></li>
    <li><a href="#block-diagrams">Introducing Block Diagrams</a></li>
    <li><a href="#open-loop-vs-closed-loop">Open Loop vs Closed Loop</a></li>
    <li><a href="#steady-state-response">Varying Steady State Behavior and System Response</a></li>
    <li><a href="#references">References</a></li>
    <li><a href="#group-work-outline">Group Work Outline</a></li>
  </ul>
</div>

## <a id="overall-physics"></a>Overall Physics Behind a Hot Air Balloon

A hot air balloon works based on the principles of buoyancy, which is the upward force exerted on an object when it displaces the surrounding fluid which creates a lift. The surrounding fluid for the hot air balloon is atmospheric air. A hot air balloon has an envelope, burner, and a basket carrying passengers and equipment. The burner heats the air inside the envelope which causes the temperature to increase and the density of the air to decrease. The relationship between pressure, temperature, and density is related through the ideal gas law formula

> PV = mRT

Rearranging this formula for density, the formula is now

> ρ = P/(RT)

where P is air pressure, R is specific gas constant, and T is absolute temperature. As the pressure inside the balloon envelope is approximately equal to the atmospheric pressure, increasing the temperature of the air inside the balloon envelope causes the density of the air to decrease. This difference in density causes the balloon to have a lift force and rise.

According to Archimedes’ Principles, the buoyancy force is equal to the weight of the fluid displaced by the object, in this case a hot air balloon.

> F<sub>B</sub> = ρgV<sub>displaced</sub>

where density is the density of the surrounding air, V is the volume displaced by the hot air balloon, and g is the gravitational acceleration. The weight of the hot air balloon is inside the envelope is

> W<sub>air</sub> = ρgV.

The balloon has to support the weight of the envelope, basket, passengers, ballast, and burners. Therefore, the overall vertical motion depends on the difference between the buoyancy force and the total weight. When the buoyancy force is greater than the total weight an upwards lift force is created and the balloon accelerates upwards. When the buoyant force is equal to the total weight the hot air balloon is in vertical equilibrium. When the buoyancy force is less than the total weight an downwards force is created and the balloon accelerates downwards.

To create a mathematical model to represent the hot air balloon we can treat the balloon as a single body that moves vertically. The forces acting on the balloon are:

- Buoyancy Force: acts upwards due to the surrounding air displaced by the balloon
- Gravitational Force: acts downwards due to the total mass of the balloon, passengers, basket, etc.
- Air Resistance: opposes the balloon's vertical motion. When the balloon moves upwards, the drag acts downwards. When the balloon moves downwards, the drag acts upwards.

The total weight of the balloon can be represented as W = (m<sub>s</sub> + ρV)g where m<sub>s</sub> represents the combined mass of the balloon structure, basket, passengers, and ballast. Using Newton’s second law, the vertical force balance becomes

> mÿ = F<sub>b</sub> − W − F<sub>d</sub>

Substituting the expression for buoyancy and weight and simplifying the equations gives:

> mÿ = gV(ρ<sub>a</sub> − ρ) − m<sub>s</sub>g − F<sub>d</sub>

This equation demonstrates that the balloon’s acceleration depends on the density difference between the surrounding air and the heated air inside the envelope, along with the weight of the balloon and air resistance.

For our mathematical model, air resistance is approximated as being proportional to vertical velocity:

> F<sub>d</sub> = bẏ

Where b is a damping coefficient that represents resistance from the surrounding air. Substituting this into the mathematical model and simplifying the equation gives:

> mÿ = gV(ρ<sub>a</sub> − ρ) − m<sub>s</sub>g − bẏ  
> F = gV(ρ<sub>a</sub> − ρ) − m<sub>s</sub>g  
> mÿ = F − bẏ

To develop our mathematical model further, the density of the heated air can be expressed using the ideal gas law giving the equation:

> mÿ = gV[ρ<sub>a</sub> − P/(RT)] − m<sub>s</sub>g − bẏ

This equation connects the internal air temperature to the vertical acceleration of the balloon. Increasing the internal temperature decreases the internal air density, increases the net upward force, and causes the balloon to rise. For the simplified model, the mass m and the balloon volume V are assumed to be constant.

The physics of a hot air balloon can be represented mathematically using the ideal gas law, Archimedes’ principle, and Newton’s second law. Heating the air inside the envelope reduces its density, creating an upward buoyant force that can overcome the combined weight of the balloon. The resulting equations of motion provide a mathematical model of the relationship between the burner input and the balloon’s altitude.

The equations above are a simplified model. They assume approximately constant balloon volume, and mass, equal internal and external pressure, uniform internal temperature, and linear drag. A real balloon has additional effects, including changing atmospheric conditions with altitude, nonuniform temperature, and nonlinear drag.

---

## <a id="block-diagrams"></a>Introducing Block Diagrams

We represent the system with block diagrams, which makes it easy to change parameters, add a controller, or introduce disturbances. Creating block diagrams in Simulink lets us simulate and plot the system's response, so we can see how it changes with different parameters and inputs.

In order to create a Simulink model of the system, we must first determine the plant. The plant is the physical system being controlled, represented by its transfer function G(s). In order to create a transfer function of our system, we take the net force determined from our physics analysis of the hot air balloon system. Taking the Laplace transform of the system’s governing equation with zero initial conditions gives:

> ℒ(mÿ = F − bẏ) ⇒ ms²Y(s) = F(s) − bsY(s)

Solving for the output over the input produces the plant transfer function.

> G(s) = Y(s)/F(s) = 1/(ms² + bs) = 1/[s(ms + b)]

The output from the plant is continuously subtracted from the reference value to determine an error at every point in time. A gain is then applied to this error to scale the magnitude of the control input of the system depending on how close the output is to its desired value. In this most basic model, a simple proportional controller is used to scale control.

The final block diagram for the simple proportional controller closed-loop system with a step input looks like this:

**Figure 1: Closed-loop proportional control block diagram**

The step reference and negative altitude feedback enter a summing junction. The error passes through a gain of 60, a saturation block, and the plant. The plant output feeds the altitude display and scope and returns to the summing junction.

The same method of creating block diagrams was applied to create representations of both the open-loop and closed-loop systems created in our analysis.

---

## <a id="open-loop-vs-closed-loop"></a>Open Loop vs Closed Loop

We compared how an open-loop force command and a closed-loop PID controller move a hot air balloon to a new height and hold it there when an external force (force of buoyancy by modulating burner) is applied. We chose to model our balloon parameters after the Cameron Balloons A-105 because Cameron publishes the envelope dimensions needed to estimate vertical drag [4]

| Parameter | Value | Basis |
| --- | --- | --- |
| Envelope volume | 2,973.27 m³ | Published A-105 specification [4] |
| Published height × maximum diameter | 19.51 m × 18.59 m | Published A-105 specification [4] |
| Standard envelope mass | 111.6 kg | Published mass of the envelope alone [4] |
| Effective inertial mass, m | 3,750 kg | Fixed model assumption that includes the inertia of the enclosed air |
| Ambient air density, ρ<sub>amb</sub> | 1.225 kg/m³ | Standard sea-level value, held constant over the modeled altitude range [4] |
| Projected drag area, A | 271.5 m² | Circular approximation from the published diameter, A = πd²/4 |
| Quadratic drag coefficient, C<sub>D</sub> | 0.47 | Assumed within the published range of about 0.30–0.50 for conventional hot-air balloons [6] |
| Linear damping coefficient, b | 78.2 N·s/m | Chosen to match quadratic drag at the design climb speed of 1.0 m/s |

I chose peak speeds for upward speed to be 2.0 m/s and 1.5 m/s downward speed. Public forums report comfortable passenger balloons limit ascent velocities to 2-3 m/s for comfort. Cameron’s published max ascent velocity is 5 m/s [7] so we are well under equipment saturation, but chosen peak speeds are treated as saturation limits since they are the bounds we chose to work with.

Since we derived a linear transfer function by assuming linear drag, roughly estimating an average velocity throughout ascent/descent to be 1.0 m/s, we can calculate resulting drag to be:

> b = 0.5 × ρ<sub>amb</sub> × A × C<sub>d</sub> × v = 78.2 N·s/m

From our chosen peak speeds, we get a force saturation limit of 156.4 N for ascent and -117.3 N for descent from the steady-speed relationship of F = bẏ

The main test starts from rest at 0 m and commands a climb to 200 m, followed by an indefinitely long hold.

| Metric | Project success criterion |
| --- | --- |
| Overshoot | At most 5 meters past the target in the direction of travel |
| Settling time | Enter and stay within ±2 m of the target (200m) within 168 seconds upon liftoff from ground |

With our upward force limit calculated previously, it takes about 146 seconds to reach from 0 to 200 meters if applying peak force continually. Accounting for braking as you approach reference height, we chose to add a 15% margin to lower bound time to thus choose a 2% settling time of 168 seconds.

**Figure 2: PID control block diagram**

The altitude is subtracted from the step reference. The error passes through the PID controller and then the plant. The plant output feeds the altitude display and the feedback loop. The reference and altitude are both sent to the scope and logged as `out.sim_out` for the MATLAB script.

**Figure 3: Open-loop block diagram**

Three step blocks, labeled Start climb, Start braking, and End braking, are summed into the force command. The command passes through the plant, 1/(3750s² + 78.2s). The altitude is sent to the scope and logged as `out.y_open`.

**Figure 4: PID vs Open-Loop at nominal drag**

At b = 78.2 N·s/m, both altitude curves approach the 200 m reference.

**Figure 5: PID vs Open-Loop at 10% extra drag**

At b = 86.02 N·s/m, the PID curve approaches the 200 m reference and the open-loop curve levels off below it.

For the 0-200 m climb, both the precomputed open-loop force schedule and the PID controller brought the balloon close to the target under nominal drag. When drag increased by 10%, the same open-loop schedule left the balloon near 182 m, about 18 m short. The PID controller used the remaining altitude error to adjust its force and bring the balloon back near 200 m with the same gains. The comparison shows that a precomputed schedule can work well when the model is accurate, while feedback makes altitude tracking less sensitive to errors in the assumed drag.

For the 0-200 m climb, the PID controller met both project success criteria at nominal drag and with 10% higher drag. From the plots, it entered and stayed within ±2 m of the target about 154–155 s after liftoff at nominal drag and 165 s after liftoff with higher drag, meeting the 168 s limit in both cases. Overshoot stayed below the 5 m limit. Open-loop control also met both criteria at nominal drag, but with 10% higher drag it leveled off near 182 m and never entered the settling band. The PID controller met the criteria with the same gains in both runs, showing that feedback made altitude tracking less sensitive to errors in the drag estimate.

---

## <a id="steady-state-response"></a>Varying Steady State Behavior and System Response

Given the previous discussions about the system and the transfer function G(s) = Y(s)/F(s) = 1/(ms² + bs) = 1/[s(ms + b)], with m = 3750 kg and b = 78.2 N · s/m, there are several ways to theoretically approach flying a hot air balloon. Within system dynamics, there are several different inputs for a function: impulse, step, and sinusoidal. These three basic inputs can be represented within our hot air balloon and will yield different steady state responses and heights.

### 1. Impulse Input

An impulse input of F(s) = A N · s would be represented as a short blast of the burner within the hot air balloon. The system response can be represented by Y(s) = (A/b)[1/s − 1/(s + b/m)] which when taken the inverse Laplace of yields y(t) = (A/b)[1 − e<sup>−(b/m)t</sup>]. Using the final value theorem, the steady state value of the height of the hot air balloon would be y<sub>ss</sub> = A/b where A is the impulse in N · s and b is the linear drag coefficient in N · s/m. In order to achieve the parameter of 200 meter steady state, A must equal 15,640 N · s and the time to reach steady state is around 250 seconds.

The system response is shown in the figure below:

**Figure 6: Impulse Response of System**

For an impulse of 15,640 N·s, the altitude rises from 0 m and approaches 200 m over the plot’s 300-second span.

However, it is clear that in real life, a hot air balloon would not rise due to an impulse input. Our system represents that it does due to several factors including we represented drag as a linear force, we did not account for any friction in the air, the hot air balloon is already inflated, and there is no extra impulse needed to get the hot air balloon off the ground. All these factors play into a real life situation, and therefore with those factored in the responses would be vastly different. In this scenario though, those assumptions are made and therefore the system responses remain different.

### 2. Step Input

A step input of F(s) = U<sub>0</sub>/s would be represented as turning the burner on and letting it stay on to produce a steady force. The system can be represented as Y(s) = U<sub>0</sub>/[s²(ms + b)] which when taken the inverse Laplace of yields y(t) = (U<sub>0</sub>/b)t − (U<sub>0</sub>m/b²)[1 − e<sup>−(b/m)t</sup>]. Because the system does not have an integrator, the hot air balloon will continue to an altitude of infinity with this input. Based on the force limit we derived, U<sub>0</sub> = 156.4 N, the balloon reaches the desired ascension speed of 2 m/s after 192 seconds.

The system response is shown in the figure below:

**Figure 7: Step Response of a System.**

For a 156.4 N step input, the altitude starts at 0 m and rises to about 500 m at 300 s.

### 3. Sinusoidal Input

A sinusoidal input of f(t) = U<sub>0</sub> sin(ωt) would be represented as periodically firing the burner to maintain the current altitude, which is the most realistic option on how hot air balloons are operated in real life. The system can be represented as Y(s) = U<sub>0</sub>ω/[s(ms + b)(s² + ω²)] which when yields a steady state equation of y<sub>ss</sub>(t) = U<sub>0</sub>|G(jω)| sin(ωt + ∠G(jω)) where |G(jω)| = 1/[ω√(b² + (mω)²)] and ∠G(jω) = −90 − tan<sup>−1</sup>(mω/b). Cycling the burner at higher frequencies would result in smaller oscillations around the steady state.

The system response is shown in the figure below:

**Figure 8: Sinusoidal Response of a System**

For ω = 2π/60 rad/s, the plotted altitude initially rises and then oscillates around approximately 19 m. The later oscillations range from about 15 m to 23 m.

A real hot balloon would use a mixture of these inputs in order to rise to a certain altitude. The step response would be used during the initial ascent in order to get the balloon to a certain height quickly and without the oscillations present in the sinusoidal input. The sinusoidal input would be used to maintain the desired altitude once it reaches a certain point.

---

## <a id="references"></a>References

[1] “Hot Air Balloon Physics,” Real World Physics Problems, 2019. [Available online](https://www.real-world-physics-problems.com/hot-air-balloon-physics.html) (accessed Dec. 07, 2026).

[2] “Hot Air Balloon - Concept and Explanation.,” BYJUS. [Available online](https://byjus.com/physics/hot-air-balloon/) (accessed Dec. 07, 2026).

[3] W. G. Phillips, “The Physics of Lift in Hot-Air Ballooning.” Balloon Life, May 19866. Accessed: Dec. 07, 2026. [Online]. [Available](https://www.brisbanehotairballooning.com.au/wp-content/uploads/BalloonPhysics.pdf)

[4] Cameron Balloons US, “A-Type,” Specifications. [Online]. [Available](https://cameronballoons.com/a-type/)

[5] National Oceanic and Atmospheric Administration, National Aeronautics and Space Administration, and United States Air Force, U.S. Standard Atmosphere, 1976, NOAA-S/T-76-1562 and NASA-TM-X-74335, Oct. 1976. [Online]. [Available](https://ntrs.nasa.gov/citations/19770009539)

[6] N. E. Daidzic, “Mathematical model of hot-air balloon steady-state vertical flight performance,” Aviation, vol. 25, no. 3, pp. 149–158, 2021, doi: 10.3846/aviation.2021.15330.

[7] Cameron Balloons Ltd., “Canada Only Addendum for A-105,” in Flight Manual, issue 10, suppl. 8.140, issue 3, sec. 2.10, p. 3, Oct. 25, 2021. [Online]. [Available](https://www.cameronballoons.co.uk/c/download/A-Type-Balloons.pdf#page=3)

---

## <a id="group-work-outline"></a>MAE 3260 Final Group Work: Exploring a System of Interest Report

Outline (two examples given below, there could be others):

| Option #1: one report, same grade for all | Option #2: separate sections/grades for each |
| --- | --- |
| Page 1: cover page | Page 1: cover page |
| Pages 2-9: any format you want in these pages, just include a few section headings in this outline) | Page 2-3: Student A technical summary. Page 4-5: Student B technical summary. Page 6-7: Student C technical summary. Page 8-9: Student D technical summary. |
| Page 10: References | Page 10: References |

**Title:** Blowing Hot Air

**Topic of Interest:** Hot Air Balloon

**Abstract:** We decided to study how a hot air balloon works. We plan to study how different inputs affect the desired output height, what the steady state response looks like, how to model it, and the overall physics of a hot air balloon. Specifically, we want to focus on representing it as a block diagram. We ended up choosing this topic because it was an overall interesting idea.

### Students/Roles

| Student | Task/Role | Portfolio |
| --- | --- | --- |
| Name | 1-3 sentence summary of student’s work and key take-aways | Link to results in student's individual portfolio |
| Dani Cheng | Investigating the steady state behavior and response of the system depending on the input given. | [Portfolio](https://cornell-mae-ug.github.io/fa26-portfolio-dcheng993/projects/2026-systems-final-groupwork/) |
| Raina Abdul Kader | Researching the overall physics behind the system and how that leads to the ODEs of a hot air balloon. | [Portfolio](https://cornell-mae-ug.github.io/fa25-portfolio-ra678-a11y/projects/2026-system-dynamics-group-work/) |
| James Kurtis | Creating a block diagram of the system based on an ODE created from the physics of the system. This will result in a Simulink model of the system. | |
| Aryaman Roongta | Looking into the difference between approaching the system as an open vs closed loop. | |

List of MAE 3260 concepts or skills used in this group work:

- ODEs
- Block diagrams
- Steady state behavior
- Feedback control law

Pages 2-9 include two pages for each student:

- Summarize technical work, including figures
- For references, use numbers/brackets (e.g. [1]) in text with list - IEEE citation format.
- Students can combine section (i.e. 4 pages for students A and B), but will get the same grade
