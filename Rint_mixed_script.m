%% cell constants
T_amb=293.15;                   %Ambient Temperature in Kelvin
Capacity=31;                 %cell initial capacity in Ah
cell_length=0.227;               %cell length in meters
cell_width=0.226;                   %cell width in meters
cell_thickness=0.0078;              %cell thickness in meters
A_cell=cell_length*cell_width;       %cell surface area in meter^2
cell_volume=A_cell*cell_thickness;   %cell volume in m^3
m_cell=0.72;                            %mass of cell in kg
Cp_cell=810.5328;               %cell specific heat capacity J/(KgK)
h_cell=5;                       %convective heat transfer coefficient in W/m^2/K

%% Lookup table data (temperature independent model)
SOC_LUT=[0; 0.1; 0.25; 0.5; 0.75; 0.9; 1.0;];    %state of charge lookup table data 
OCV_LUT=[3.49; 3.55; 3.62; 3.71; 3.91; 4.17; 4.19];    %ocv lookup table data
R_int_LUT=[0.0085; 0.0085; 0.0087; 0.0082; 0.0083; 0.0085; 0.0097]; %internal resistance lookup table data


%% Lookup table data (temperature dependent model)
SOC_LUT=[0; 0.1; 0.25; 0.5; 0.75; 0.9; 1.0];    %state of charge lookup table data 
Temperature_LUT1=[278.15, 293.15, 313.15];       %Temperature lookup table data 
Capacity_LUT1=[28.01, 27.63, 27.64];             %Capacity lookup table data
OCV_LUT1 = [3.49, 3.51, 3.52;   %ocv lookup table data
          3.55, 3.56, 3.56;
          3.62, 3.64, 3.64;
          3.71, 3.71, 3.72;
          3.91, 3.93, 3.94;
          4.07, 4.08, 4.08;
          4.19, 4.19, 4.19];     

R_int_LUT1 = [0.0117,0.0085, 0.009;
             0.0110,0.0085, 0.009;
             0.0114,0.0087,0.0092;
             0.0107,0.0082,0.0088;
             0.0107,0.0083,0.0091;
             0.0113,0.0085,0.0089;
             0.0116,0.0085,0.0089]; %internal resistance lookup table data

%% Simulation Run time 
set_param('Rint_Mixed_Model', 'StopTime','3600')

%% Simulation
sim Rint_Mixed_Model.slx

%% Results
figure(1)
plot(ans.soc(:,1), ans.soc(:,2))
hold on
plot(ans.soc_t(:,1), ans.soc_t(:,2))
xlabel ('time(s)')
ylabel('state of charge(%))')
legend('soc without temperature influence', 'soc with temperature influence')
grid on


figure(2)
plot(ans.OCV(:,1),ans.OCV(:,2))
hold on
plot(ans.OCV_t(:,1),ans.OCV_t(:,2))
xlabel ('time(s)')
ylabel('open circuit voltage(V))')
legend('OCV without temperature influence', 'OCV with temperature influence')
grid on


figure(3)
plot(ans.temp(:,1), ans.temp(:,2))
hold on
plot(ans.temp_t(:,1), ans.temp_t(:,2))
xlabel ('time(s)')
ylabel('Temperature(K))')
legend('without temprature influence', 'with temperature influence')
grid on


figure(4)
plot(ans.ploss(:,1), ans.ploss(:,2))
hold on
plot(ans.ploss_t(:,1), ans.ploss_t(:,2))
xlabel ('time(s)')
ylabel('power loss(watts))')
legend('power loss without temperature influence', 'power loss with temperature influence')
grid on



figure(5)
plot(ans.rint(:,1), ans.rint(:,2))
hold on
plot(ans.rint_t(:,1), ans.rint_t(:,2))
xlabel ('time(s)')
ylabel('internal resistance(ohms))')
legend('internal resistance without temperature influence', 'internal resistance with temperature influence')
grid on


figure(6)
plot(ans.vt(:,1), ans.vt(:,2))
hold on
plot(ans.vt_t(:,1), ans.vt_t(:,2))
xlabel ('time(s)')
ylabel('terminal voltage(V))')
legend('terminal voltage without temperature influence', 'terminal voltage with temperature influence')
grid on

