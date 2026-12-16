// Exact partial closed-ball covering decision in Q6.
// g++ -O3 -std=c++17 partial-cover-agent8.cpp -o partial-cover
// ./partial-cover 11 2 ; ./partial-cover 10 4
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
using namespace std; using U=uint64_t;
U ball[64]; long long nodes=0; int K,H; U sol=0,solh=0;
int pc(U x){return __builtin_popcountll(x);}
int pop(U&x){int j=__builtin_ctzll(x);x&=x-1;return j;}
bool dfs(U avail,U covered,U holes,U sel,int r){
 ++nodes;
 int h=H-pc(holes);if(h<0)return false;
 U un=~(covered|holes);
 if(pc(un)<=h){sol=sel;solh=holes|un;return true;}
 if(r==0)return false;
 U forced=0;
 for(U x=un;x;){int v=pop(x);if(!(ball[v]&avail))forced|=U(1)<<v;}
 if(forced){
   int f=pc(forced);if(f>h)return false;
   holes|=forced;un&=~forced;h-=f;
   if(pc(un)<=h){sol=sel;solh=holes|un;return true;}
 }
 // Sum the r largest gains, ignoring mutual overlap: a valid upper bound.
 int hist[8]={};
 for(U x=avail;x;){int c=pop(x);hist[pc(ball[c]&un)]++;}
 int maxgain=0,left=r;
 for(int g=7;g>=1&&left;g--){int take=min(left,hist[g]);maxgain+=take*g;left-=take;}
 if(maxgain+h<pc(un))return false;
 // Branch on an undecided vertex with few available covering centres.
 array<U,64> opt{};array<int,64> verts{};int nv=0;
 int vbest=-1,best=8,btie=-1;
 for(U x=un;x;){
   int v=pop(x);opt[v]=ball[v]&avail;verts[nv++]=v;int t=pc(opt[v]);int tie=0;
   for(U y=opt[v];y;){int c=pop(y);tie+=7-pc(ball[c]&un);}
   if(t<best||(t==best&&tie>btie)){vbest=v;best=t;btie=tie;}
 }
 U opts=opt[vbest];array<int,7> choices{};int nc=0;
 for(U x=opts;x;)choices[nc++]=pop(x);
 sort(choices.begin(),choices.begin()+nc,[&](int a,int b){return pc(ball[a]&un)>pc(ball[b]&un);});
 U rem=avail;
 // Unique branch by the first chosen covering centre; otherwise v is a hole.
 for(int i=0;i<nc;i++){
   int c=choices[i];U bit=U(1)<<c;rem&=~bit;
   if(dfs(rem,covered|ball[c],holes,sel|bit,r-1))return true;
 }
 if(h>0&&dfs(rem,covered,holes|(U(1)<<vbest),sel,r))return true;
 return false;
}
int main(int argc,char**argv){
 if(argc!=3)return 2;
 K=atoi(argv[1]);H=atoi(argv[2]);
 if(K<1||K>64||H<0||H>=64)return 2;
 for(int v=0;v<64;v++){
   ball[v]=U(1)<<v;
   for(int j=0;j<6;j++)ball[v]|=U(1)<<(v^(1<<j));
 }
 // Translation of any nonempty feasible code makes one centre zero.
 bool ok=dfs(~U(1),ball[0],0,1,K-1);
 cout<<"TOTAL "<<nodes<<" feasible "<<ok<<endl;
 if(ok){for(U x=sol;x;)cout<<pop(x)<<",";cout<<" holes ";for(U x=solh;x;)cout<<pop(x)<<",";cout<<endl;}
}
