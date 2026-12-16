#include <algorithm>
#include <array>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
struct Search{
 int p,n,target,best=-1,score=0;uint64_t rng,moves=0;double seconds;
 vector<array<int,7>> nb,affected;vector<unsigned char>x,bestx;vector<int>reward;
 chrono::steady_clock::time_point started;
 uint64_t random(){rng^=rng<<13;rng^=rng>>7;rng^=rng<<17;return rng;}
 int add(int a,int b){return(a%p+b%p)%p+p*((a/p+b/p)%p);}
 int sub(int a,int b){return(a%p-b%p+p)%p+p*((a/p-b/p+p)%p);}
 double elapsed(){return chrono::duration<double>(chrono::steady_clock::now()-started).count();}
 int local(int c){auto z=nb[c];return x[z[0]]+!(x[z[0]]||x[z[1]]||x[z[2]])
  +(x[z[0]]&&(!(x[z[1]]||x[z[2]])||!(x[z[3]]||x[z[4]])||!(x[z[5]]||x[z[6]])));}
 void report(const char*status){
  vector<int>A,D,private_for(n,-1);vector<char>inD(n);
  for(int a=0;a<n;a++)if(bestx[a])A.push_back(a);
  int labels[3]={0,1,p};
  for(int d=0;d<n;d++){int count=0,hit=-1;for(int s:labels){int a=add(d,s);if(bestx[a]){count++;hit=a;}}
   if(!count)inD[d]=1;else if(count==1&&private_for[hit]<0)private_for[hit]=d;}
  for(int d:private_for)if(d>=0)inD[d]=1;
  for(int d=0;d<n;d++)if(inD[d])D.push_back(d);
  if(int(A.size()+D.size())!=best){cerr<<"score inconsistency"<<endl;exit(2);}
  for(int a:A){int degree=0;for(int s:labels)degree+=inD[sub(a,s)];if(degree>1){cerr<<"left degree failure"<<endl;exit(2);}}
  for(int d:D){int degree=0;for(int s:labels)degree+=bestx[add(d,s)];if(degree>1){cerr<<"right degree failure"<<endl;exit(2);}}
  cout<<"{\"status\":\""<<status<<"\",\"side\":"<<p<<",\"target\":"<<target<<",\"score\":"<<best
      <<",\"moves\":"<<moves<<",\"seconds\":"<<elapsed()<<",\"A\":[";
  for(size_t i=0;i<A.size();i++){if(i)cout<<",";cout<<A[i];}cout<<"],\"D\":[";
  for(size_t i=0;i<D.size();i++){if(i)cout<<",";cout<<D[i];}cout<<"]}"<<endl;
 }
 void keep(){if(score>best){best=score;bestx=x;report(best>=target?"FOUND":"IMPROVEMENT");}}
 void refresh(){score=0;for(int a=0;a<n;a++){reward[a]=local(a);score+=reward[a];}keep();}
 bool trial(int pos,double cutoff){
  int delta=0;array<int,7>updated;x[pos]^=1;
  for(int j=0;j<7;j++){int c=affected[pos][j];updated[j]=local(c);delta+=updated[j]-reward[c];}
  bool accept=delta>=0||cutoff<0; // negative cutoff forces a perturbation.
  if(!accept)accept=(double(random()>>11)*(1.0/9007199254740992.0))<exp(double(delta)/cutoff);
  if(accept){for(int j=0;j<7;j++)reward[affected[pos][j]]=updated[j];score+=delta;keep();}
  else x[pos]^=1;
  moves++;return accept;
 }
 void seed(int kind){
  if(kind==0){for(auto &v:x)v=random()&1;}
  else if(kind==1){x=bestx;refresh();int count=2+random()%(max(3,n/5));for(int j=0;j<count;j++)trial(random()%n,-1);return;}
  else if(kind==2){ // Period-four sharp C4^2 pattern, all phase shifts.
   const int bits[16]={1,1,0,1,1,0,0,1,0,0,0,0,1,1,1,1};int a0=random()%4,b0=random()%4;
   for(int a=0;a<n;a++)x[a]=bits[((a%p+a0)%4)+4*((a/p+b0)%4)];
  }
  else if(kind==3){ // Pull back a random optimized one-dimensional word.
   vector<unsigned char>word(p);for(auto&v:word)v=random()&1;
   int slope=2+random()%(p-2),offset=random()%p;
   for(int a=0;a<n;a++)x[a]=word[(a%p+slope*(a/p)+offset)%p];
  }
  else { // Period-three occupancy-ten construction.
   const int bits[9]={1,0,1,0,0,1,1,0,1};int a0=random()%3,b0=random()%3;
   for(int a=0;a<n;a++)x[a]=bits[((a%p+a0)%3)+3*((a/p+b0)%3)];
  }
  refresh();
 }
 Search(int side,int want,double wall,uint64_t seed):p(side),n(side*side),target(want),rng(seed),seconds(wall),nb(n),affected(n),x(n),bestx(n),reward(n){
  started=chrono::steady_clock::now();int offsets[7]={0,1,p,p-1,2*p-1,p*(p-1),p*(p-1)+1};
  for(int a=0;a<n;a++)for(int j=0;j<7;j++){nb[a][j]=add(a,offsets[j]);affected[a][j]=sub(a,offsets[j]);}
 }
 void run(){
  seed(0);int epoch=0;
  while(best<target&&elapsed()<seconds){
   seed(epoch%10==0?0:epoch%7==0?2:epoch%11==0?3:epoch%13==0?4:1);
   int sweeps=200+random()%500;double high=0.45+double(random()%1000)/1000.0;
   for(int sweep=0;sweep<sweeps&&best<target;sweep++){
    double fraction=double(sweep)/sweeps;
    double temp=high*pow(0.035/high,fraction);
    for(int j=0;j<n;j++)trial(random()%n,temp);
    if((sweep&31)==0&&elapsed()>=seconds)break;
   }
   epoch++;
  }
  report(best>=target?"FOUND":"BOUNDED_NO_TARGET");
 }
};
int main(int argc,char**argv){if(argc<5)return 2;Search s(atoi(argv[1]),atoi(argv[2]),atof(argv[3]),strtoull(argv[4],nullptr,10));s.run();}
