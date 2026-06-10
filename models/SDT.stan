data {
  int<lower=1> N;
  array[N] int<lower=0, upper=1> y; //light resp 
  vector[N] x1; //dark:speed dummy
  vector[N] x2; //light:acc dummy
  vector[N] x3; //light:speed dummy
}

parameters {
  real baseline; //dark:acc
  real dark_speed; 
  real light_acc;
  real light_speed;
}

model {
  // priors
  baseline ~ normal(0, 1);
  dark_speed ~ normal(0, 1);
  light_acc ~ normal(0, 1);
  light_speed ~ normal(0, 1);

  // likelihood
  vector[N] eta;
  vector[N] p;
  eta = baseline 
      + dark_speed * x1 
      + light_acc * x2 
      + light_speed * x3;
  p = Phi(eta);
  y ~ bernoulli(p);
}

