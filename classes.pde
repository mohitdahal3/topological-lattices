class Particle{
  DVector position;
  DVector velocity;
  DVector acceleration;
  DVector force;
  double mass;
  double charge;
  double radius;
  
  
  Particle(double x , double y , double charge){
    this.position = new DVector(x , y);
    this.velocity = DVector.random2D().mult(INITIAL_VELOCITY_MAGNITUDE);
    this.acceleration = new DVector(0 , 0);
    this.force = new DVector(0 , 0);
    
    this.mass = PARTICLE_MASS;
    this.charge = charge;
    this.radius = PARTICLE_RADIUS;
    
  }
  
  
  void show(){
    noStroke();
    
    if(this.charge > 0){
      fill(POSITIVE_COLOR);
    }else{
      fill(NEGATIVE_COLOR);
    }
    
    circle(this.position.xf() , this.position.yf() , (float)this.radius * 2);
    
  }
  
  
  void update(){
    this.acceleration = DVector.div(this.force.copy() , this.mass);
    
    this.velocity.add(this.acceleration);
    this.position.add(this.velocity);
    
    this.force.mult(0);
    
    this.velocity.div(dampening);
  }
  
  
  void affect(Particle other){
    DVector direction = DVector.sub(other.position , this.position);
    
    double dx , dy , r;
    dx = Math.abs(this.position.x - other.position.x);
    dy = Math.abs(this.position.y - other.position.y);
    
    
    if(world == "torus"){
      
      if(dx > width - dx){
        dx = width - dx;
        direction.x = ((-direction.x) / abs(direction.xf()) ) * dx;
      }
      
      if(dy > height - dy){
        dy = height - dy;
        direction.y = ((-direction.y) / abs(direction.yf()) ) * dy;
      }
      
      
    }else if(world == "cylinder"){
      if(dx > width - dx){
        dx = width - dx;
        direction.x = ((-direction.x) / abs(direction.xf()) ) * dx;
      }
    }else if(world == "box"){
      // Do nothing;
    }else{
      noLoop();
    }
    

    r = Math.sqrt(Math.pow(dx , 2) + Math.pow(dy , 2));
    
    if(r < this.radius + other.radius){
      r = this.radius + other.radius;
    }
    
    double magnitude = (K * this.charge * other.charge) / Math.pow(r,3);
    
    DVector forceToApply = new DVector(direction).mult(magnitude);
    
    other.applyForce(forceToApply);
  }
  
  
  void applyForce(DVector force){
    this.force.add(force.copy());
  }
  
  boolean containsMouse(){
    return (dist(this.position.xf() , this.position.yf() , mouseX , mouseY) < this.radius);
  }

}
