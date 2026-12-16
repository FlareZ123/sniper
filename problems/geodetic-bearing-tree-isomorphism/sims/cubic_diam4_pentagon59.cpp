#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using U=uint64_t;
const int MAXN=40;
struct Solver {
 U adj[MAXN]={},pent=0;
 int n=20, mask[MAXN]={},need[MAXN]={};
 long long bcases=0,types=0,attachments=0,nodes=0,leaves=0,solutions=0, tested[41]={};
 int deg(int v) const {return __builtin_popcountll(adj[v]);}
 static int bit(U x){return __builtin_ctzll(x);}
 static int pop(int x){return __builtin_popcount((unsigned)x);}
 static int group(int b){return (b-10)/2;}
 void raw(int u,int v){adj[u]|=U(1)<<v;adj[v]|=U(1)<<u;}
 void undo(int u,int v){adj[u]^=U(1)<<v;adj[v]^=U(1)<<u;}
 // Before adding uv inspect every simple existing u-v path of length <=5.
 // Reject triangles, squares, hexagons and any new pentagon intersecting an old one.
 bool paths(int u,int v,int d,U seen,U &newpent) const {
  if(u==v){
   if(d==2||d==3||d==5)return false;
   if(d==4){if((seen&pent)||newpent)return false;newpent=seen;}
   return true;
  }
  if(d==5)return true;
  U candidates=adj[u]&~seen;
  while(candidates){int w=bit(candidates);candidates&=candidates-1;if(!paths(w,v,d+1,seen|(U(1)<<w),newpent))return false;}
  return true;
 }
 bool add(int u,int v,U &saved){
  if(u==v||deg(u)>=3||deg(v)>=3||(adj[u]&(U(1)<<v)))return false;
  U np=0;
  if(!paths(u,v,0,U(1)<<u,np))return false;
  saved=pent;pent|=np;raw(u,v);return true;
 }
 void remove(int u,int v,U saved){undo(u,v);pent=saved;}
 static int near(int m){return (m | ((m<<1)&31) | (m>>4) | (m>>1) | ((m&1)<<4))&31;}
 bool consume(int v,int contribution){int x=contribution&~mask[v];if(x&~need[v])return false;need[v]^=x;return true;}
 bool compatible(int u,int v) const {
  if(u==v||deg(u)==3||deg(v)==3||(adj[u]&(U(1)<<v)))return false;
  if(mask[u]==0&&mask[v]==0)return false;
  if((mask[v]&~mask[u])&~need[u])return false;
  if((mask[u]&~mask[v])&~need[v])return false;
  return true;
 }
 bool check(){
  U all=(U(1)<<n)-1;
  for(int r=0;r<n;r++){
   U seen=U(1)<<r,f=seen;
   for(int d=0;d<4&&f;d++){
    U nxt=0;
    while(f){int u=bit(f);f&=f-1;U a=adj[u]&~seen;if(nxt&a)return false;nxt|=a;}
    seen|=nxt;f=nxt;
   }
   if(seen!=all)return false;
  }
  return true;
 }
 // Fill every remaining edge at u, choosing increasing v to avoid permutation duplicates.
 void fill(int u,int first){
  if(deg(u)==3){if(!need[u])complete();return;}
  int slots=3-deg(u),remaining=0,possible=0;
  for(int v=first;v<n;v++)if(compatible(u,v)){remaining++;possible|=mask[v]&~mask[u];}
  if(remaining<slots||(need[u]&~possible))return;
  for(int v=first;v<n;v++)if(compatible(u,v)){
   U saved;int a=need[u],b=need[v];
   if(!add(u,v,saved))continue;
   bool ok=consume(u,mask[v])&&consume(v,mask[u]);
   if(ok&&!(deg(v)==3&&need[v]))fill(u,v+1);
   need[u]=a;need[v]=b;remove(u,v,saved);
  }
 }
 void complete(){
  nodes++;
  int u=-1,best=100000;
  for(int v=20;v<n;v++){
   int slots=3-deg(v);
   if(!slots){if(need[v])return;continue;}
   int count=0,possible=0,maxgain=0;
   for(int w=20;w<n;w++)if(compatible(v,w)){count++;int gain=mask[w]&~mask[v];possible|=gain;maxgain=max(maxgain,pop(gain));}
   if(count<slots||(need[v]&~possible)||pop(need[v])>slots*maxgain)return;
   int score=count; if(slots==2)score=count*(count-1)/2; if(slots==3)score=count*(count-1)*(count-2)/6;
   if(score<best){best=score;u=v;}
  }
  if(u<0){leaves++;tested[n]++;if(check()){solutions++;cout<<"SOLUTION n="<<n<<"\n";for(int v=0;v<n;v++)cout<<v<<":"<<adj[v]<<"\n";cout.flush();}return;}
  fill(u,20);
 }
 // X3 masks fixed, with X4 at the end. Need contributions through B-B edges.
 void start_completion(){
  for(int b=10;b<20;b++)assert(deg(b)==3);
  for(int v=20;v<n;v++){
   need[v]=31^near(mask[v]);
   U bs=adj[v];
   while(bs){int b=bit(bs);bs&=bs-1;U bbs=adj[b]&(((U(1)<<20)-1)^((U(1)<<10)-1));while(bbs){int b2=bit(bbs);bbs&=bbs-1;if(!consume(v,1<<group(b2)))return;}}
   if(deg(v)==3&&need[v])return;
  }
  attachments++;complete();
 }
 int lastX=20;
 // Assign B neighbors to X3 v, one in each mask group. Within equal masks,
 // require nondecreasing binary endpoint-choice code (permute X labels).
 void attach(int v,int previous){
  if(v==lastX){start_completion();return;}
  int m=mask[v];int mincode=(v>20&&mask[v-1]==m)?previous:0;
  for(int code=mincode;code<32;code++)if(!(code&~m)){
   int bs[5],k=0;U saved[5];bool ok=true;
   for(int i=0;i<5;i++)if((m>>i)&1){int b=10+2*i+((code>>i)&1);if(!add(v,b,saved[k])){ok=false;break;}bs[k++]=b;}
   if(ok)attach(v+1,code);
   while(k){--k;remove(v,bs[k],saved[k]);}
  }
 }
 int h[5]={},R[5]={},V[5]={},W[5]={},Ucnt[5]={};
 // h_i: B-edge between groups i-1 and i+1.
 void emit_types(){
  int v=0,w=0,u=0;
  for(int i=0;i<5;i++){
   Ucnt[i]=R[i]-V[i]-V[(i+4)%5]-W[i]-W[(i+4)%5]-W[(i+3)%5];
   if(Ucnt[i]<0)return;
   u+=Ucnt[i];v+=V[i];w+=W[i];
  }
  for(int z=0;z<=v/2;z++){
   n=20+u+v+w+z;if(n<34||n>40||n%2||z>2*u)continue;
   types++;
   vector<int> ms;
   for(int i=0;i<5;i++){
    for(int j=0;j<Ucnt[i];j++)ms.push_back(1<<i);
    for(int j=0;j<V[i];j++)ms.push_back((1<<i)|(1<<((i+1)%5)));
    for(int j=0;j<W[i];j++)ms.push_back((1<<i)|(1<<((i+1)%5))|(1<<((i+2)%5)));
   }
   sort(ms.begin(),ms.end());lastX=20+ms.size();assert(lastX+z==n);
   for(int i=20;i<n;i++)mask[i]=i<lastX?ms[i-20]:0;
   attach(20,0);
  }
 }
 void chooseV(int i){if(i==5){emit_types();return;}for(V[i]=0;V[i]<=min(R[i],R[(i+1)%5]);V[i]++)chooseV(i+1);}
 void chooseW(int i){if(i==5){chooseV(0);return;}int mx=h[(i+1)%5]?min({R[i],R[(i+1)%5],R[(i+2)%5]}):0;for(W[i]=0;W[i]<=mx;W[i]++)chooseW(i+1);}
 void bdone(){
  // B vertex interchanges within each group; pick least endpoint encoding
  // for B-edge pattern. Rotations/reflections not needed.
  vector<int> old;
  for(int i=0;i<5;i++)if(h[i]){int l=(i+4)%5,r=(i+1)%5;for(int a=0;a<2;a++)for(int b=0;b<2;b++)if(adj[10+2*l+a]&(U(1)<<(10+2*r+b)))old.push_back(2*a+b);}
  for(int sw=1;sw<32;sw++){
   vector<int> nw;int p=0;for(int i=0;i<5;i++)if(h[i])nw.push_back(old[p++]^(2*((sw>>((i+4)%5))&1)+((sw>>((i+1)%5))&1)));
   if(nw<old)return;
  }
  bcases++;
  for(int i=0;i<5;i++)R[i]=6-deg(10+2*i)-deg(11+2*i);
  chooseW(0);
 }
 void chooseB(int i,int hsum){
  if(i==5){bdone();return;}
  h[i]=0;chooseB(i+1,hsum);
  if(hsum==3)return;
  h[i]=1;int l=(i+4)%5,r=(i+1)%5;
  for(int a=0;a<2;a++)for(int b=0;b<2;b++){
   int u=10+2*l+a,v=10+2*r+b;U saved;
   if(add(u,v,saved)){chooseB(i+1,hsum+1);remove(u,v,saved);}
  }
  h[i]=0;
 }
 void run(){
  for(int i=0;i<5;i++){raw(i,(i+1)%5);raw(i,5+i);raw(5+i,10+2*i);raw(5+i,11+2*i);}pent=31;
  chooseB(0,0);
  cout<<"B patterns="<<bcases<<" type multisets="<<types<<" attachments="<<attachments<<" completion nodes="<<nodes<<" complete candidates="<<leaves<<" solutions="<<solutions<<"\n";
  for(int k=34;k<=40;k+=2)cout<<"n="<<k<<" complete candidates="<<tested[k]<<"\n";
 }
};
int main(){Solver s;s.run();}
