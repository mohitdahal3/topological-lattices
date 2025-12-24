double PARTICLE_MASS;
double PARTICLE_CHARGE;
double PARTICLE_RADIUS;
double INITIAL_VELOCITY_MAGNITUDE;

double K;    //  (1 / 4 * Pi * e)

color POSITIVE_COLOR;
color NEGATIVE_COLOR;


String world;  //Torus or Cylinder or box


int numParticles;

double dampening;


ArrayList<Particle> particles;


void setup(){
  //size(1200,800);
  fullScreen();
  
  PARTICLE_MASS = 100;
  PARTICLE_CHARGE = 10;
  PARTICLE_RADIUS = 10;
  INITIAL_VELOCITY_MAGNITUDE = 0;
  
  K = 2000;
  
  dampening = 1.002;    // More than 1 means dampening.
  
  POSITIVE_COLOR = color(#F2003D);
  NEGATIVE_COLOR = color(#123698);
  
  world = "torus";
  //world = "cylinder";
  //world = "box";
  
  
  numParticles = 0;
  
  println("Number of particles: " + numParticles);
  
  
  particles = new ArrayList<Particle>();
  
  for(int i = 0; i < numParticles; i++){
    Particle p = new Particle(random(width) , random(height) , PARTICLE_CHARGE);
    
    particles.add(p);
  }
  
  
}


void draw(){
  background(0);
  
  for(Particle p1 : particles){
    for(Particle p2 : particles){
      if(p1 != p2){
        p1.affect(p2);
      }
    }
  }
  
  for(Particle p : particles){  
    p.update();
    p.show();
  }
  
  if(world == "torus"){
    torus_wrap_around();
    torus_wrap_around_effects();
  }else if(world == "cylinder"){
    cylinder_wrap_around();
    cylinder_wrap_around_effects();
  }else if(world == "box"){
    box_wrap_around();
  }
  
  
}


void torus_wrap_around(){
  for(Particle p : particles){  
    
    if(p.position.x < 0){
      p.position.x = width + p.position.xf() + 1;
    }else if(p.position.x > width){
      p.position.x = (p.position.xf() - width) - 1;
    }
    
    
    if(p.position.y < 0){
      p.position.y = height + p.position.yf() + 1;
    }else if(p.position.y > height){
      p.position.y = (p.position.yf() - height) - 1;
    }
    
  }
}


void torus_wrap_around_effects(){
  for(Particle p : particles){  
    
    noStroke();
    if(p.charge > 0){
      fill(POSITIVE_COLOR);
    }else{
      fill(NEGATIVE_COLOR);
    }
    
    if(p.position.x < p.radius){
      float d = (float)p.radius - p.position.xf();
      
      circle(width + (float)p.radius - d , p.position.yf() , (float)p.radius * 2);
      
    }else if(p.position.x > width - (float)p.radius){
      float d = p.position.xf() - (width - (float)p.radius);
      
      circle(d - (float)p.radius , p.position.yf() , (float)p.radius * 2);
    }
    
    
    if(p.position.yf() < p.radius){
      float d = (float)p.radius - p.position.yf();
      
      circle(p.position.xf(), height + (float)p.radius - d , (float)p.radius * 2);
      
    }else if(p.position.y > height - (float)p.radius){
      float d = p.position.yf() - (height - (float)p.radius);
      
      circle(p.position.xf() , d - (float)p.radius , (float)p.radius * 2);
    }
    
  }
}




void cylinder_wrap_around(){
  for(Particle p : particles){  
    
    if(p.position.x < 0){
      p.position.x = width + p.position.xf() + 1;
    }else if(p.position.x > width){
      p.position.x = (p.position.xf() - width) - 1;
    }
    
    
    if(p.position.y < 0){
      p.position.y = 0;
      p.velocity.y = p.velocity.y * -1;
    }else if(p.position.y > height){
      p.position.y = height;
      p.velocity.y = p.velocity.y * -1;
    }
    
  }
}

void cylinder_wrap_around_effects(){
  for(Particle p : particles){  
    
    noStroke();
    if(p.charge > 0){
      fill(POSITIVE_COLOR);
    }else{
      fill(NEGATIVE_COLOR);
    }
    
    if(p.position.x < p.radius){
      float d = (float)p.radius - p.position.xf();
      
      circle(width + (float)p.radius - d , p.position.yf() , (float)p.radius * 2);
      
    }else if(p.position.x > width - (float)p.radius){
      float d = p.position.xf() - (width - (float)p.radius);
      
      circle(d - (float)p.radius , p.position.yf() , (float)p.radius * 2);
    }
    
  }
}


void box_wrap_around(){
  for(Particle p : particles){  
    
    if(p.position.x < 0){
      p.position.x = 0;
      p.velocity.x = p.velocity.x * -1;
    }else if(p.position.x > width){
      p.position.x = width;
      p.velocity.x = p.velocity.x * -1;
    }
    
    
    if(p.position.y < 0){
      p.position.y = 0;
      p.velocity.y = p.velocity.y * -1;
    }else if(p.position.y > height){
      p.position.y = height;
      p.velocity.y = p.velocity.y * -1;
    }
    
  }
}

void keyPressed(){
  if(key == 'n'){
    Particle p = new Particle(mouseX , mouseY , -PARTICLE_CHARGE);
    particles.add(p);
    println("Number of Particles: " + particles.size());
  }
  
  if(key == 'p'){
    Particle p = new Particle(mouseX , mouseY , PARTICLE_CHARGE);
    particles.add(p);
    println("Number of Particles: " + particles.size());
  }
  
  if(key == 'x'){
    particles.clear();
    println("Number of Particles: " + particles.size());
  }
  
  if(key == 'd'){
    Particle particleToRemove = null;
    boolean found = false;
    for(Particle p: particles){
      if(p.containsMouse()){
        particleToRemove = p;
        found = true;
        break;
      }
    }
    if(found){
      particles.remove(particleToRemove);
    }
    
    println("Number of Particles: " + particles.size());
    
  }
}
