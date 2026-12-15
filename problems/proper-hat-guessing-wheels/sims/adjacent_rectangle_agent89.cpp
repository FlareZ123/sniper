// Exhaustive six-label local relaxation for the forbidden 4x4 rectangle.
// Compile: g++ -O3 -std=c++20 adjacent_rectangle_agent89.cpp -o check
#include <cassert>
#include <iostream>
using namespace std;
constexpr int FULL=63;
int pc(int m){return __builtin_popcount((unsigned)m);}
int Z[6], S[6], cand[6], F[6], X[6], countY[6];
int A,B;
long long families=0,searchnodes=0;
bool complete(int a){
 if(a==6){for(int y=0;y<6;y++)if(countY[y]!=3)return false;return true;}
 if(A>>a&1)return complete(a+1);
 for(int x=0;x<=FULL;x++)if(pc(x)==3 && !(x>>a&1)){
  bool ok=true;for(int y=0;y<6;y++)if((x>>y&1)&&countY[y]>=3)ok=false;
  if(!ok)continue;for(int y=0;y<6;y++)if(x>>y&1)countY[y]++;X[a]=x;
  if(complete(a+1))return true;
  for(int y=0;y<6;y++)if(x>>y&1)countY[y]--;
 }
 return false;
}
bool searchX(int a){
 searchnodes++;
 if(a==6)return complete(0);
 if(!(A>>a&1))return searchX(a+1);
 for(int x=0;x<=FULL;x++)if(pc(x)==3 && !(x>>a&1)){
  bool ok=true;int old[6];for(int y=0;y<6;y++){
   old[y]=F[y];if((x>>y&1)&&countY[y]>=3)ok=false;
   int d=x&S[y];if(pc(d)>=3)ok=false;
   else if(pc(d)==2){F[y]&=d;if(!F[y])ok=false;}
  }
  if(ok){for(int y=0;y<6;y++)if(x>>y&1)countY[y]++;X[a]=x;
   if(searchX(a+1))return true;
   for(int y=0;y<6;y++)if(x>>y&1)countY[y]--;
  }
  for(int y=0;y<6;y++)F[y]=old[y];
 }
 return false;
}
bool searchZ(int y){
 if(y==6){
  for(int x=0;x<6;x++){
   S[x]=FULL^(1<<x);
   for(int u=0;u<6;u++)if(Z[u]>>x&1)S[x]&=~(1<<u);
   // If x occurs in no Z, 12 - n_x >= 9 demands exceed capacity 7.
   if(pc(S[x])>=5)return false;
   F[x]=FULL^(1<<x);countY[x]=0;
  }
  families++;return searchX(0);
 }
 for(int z=0;z<=FULL;z++)if(pc(z)<=2 && !(z>>y&1)){
  bool ok=true;int old[6];
  for(int b=0;b<6;b++){
   old[b]=cand[b];
   // A two-element Z not containing b needs f0(b) in Z.
   if((B>>b&1)&&pc(z)==2&&!(z>>b&1)){cand[b]&=z;if(!cand[b])ok=false;}
  }
  if(ok){Z[y]=z;if(searchZ(y+1))return true;}
  for(int b=0;b<6;b++)cand[b]=old[b];
 }
 return false;
}
int main(){
 B=15;
 // All 4-subsets A up to simultaneous relabeling stabilizing B:
 // |A intersect B| = 4,3,2 respectively.
 for(int a:{15,23,51}){
  A=a;for(int x=0;x<6;x++)cand[x]=FULL^(1<<x);
  families=searchnodes=0;
  bool sat=searchZ(0);
  cout<<"A="<<A<<" B="<<B<<" "<<(sat?"SAT":"UNSAT")
      <<" families="<<families<<" nodes="<<searchnodes<<endl;
  assert(!sat && families==182302);
  assert(searchnodes==(a==15?2925750:a==23?4235712:4623327));
 }
}
