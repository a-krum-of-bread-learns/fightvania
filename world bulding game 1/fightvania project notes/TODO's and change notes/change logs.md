# 0.6
THIS UPDATE WILL BREAK THINGS FROM THE PREVIOUS VERSION I'M PRETTY SURE I HAVEN'T FORMALLY CHECKED BUT QUITE A FEW BIG SYSTEM CHANGES SO I WOULD EXPECT IT TO BREAK AND THAT YOU WOULD HAVE TO REASSIGN A LOT OF STUFF so back up before you update
### update summary 
reason for 0.6: animation tool has been split and rewritten giving **repeatable** results for the player. this updated animation tool has rewritten much of the project around it 
bug fix for spawn object is now usable 
a few small things might have broken too 

### Some detail
- projectiles have been re written
- hit box now has exported flag treat as projectile witch set to true if a child class projectile is used
- animation tool is now 2 separate things one for player and one for projectiles 
- animations no longer uses tween giving a lot more repeatability 
- spawn object for the player works (limited to one object per spawn object node) 
- projectile class has been shorted by moving much of the projectile logic into projectile animation tool 
- stun manager uses player animation tool now
- DASH NODE HAS BEEN REMOVED FROM BASE CHARACTERS and deleted form project make it an attack you have more control that way 
- boolean is_dashing also removed 
- keep_momentum_of_start has been removed form attacks as i don't know how to implement it well 
- a dash has been added to move list and are considered special moves (meaning they are cancel able when special cancel is enabled) note at some point dash cancel will be its own category 
- a few new bugs probably that i don't recall
- a few new broken things probably that i don't recall
- a few unused code lines may still exist 
- folders have been moved removed many unnecessary files hopefully this is the last time 


### next goals 
I will finish my 1st public game with this version or a little bit of updates.

# 0.6 + 

### Some detail
- none yet
