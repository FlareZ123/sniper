#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <vector>
using namespace std;
using Mask=uint32_t;
int n,l,t,limit,outer; Mask adj[24]; int remd[24],deg[24],part[24];
uint64_t leaves=0,connected=0,passedV=0,passedE=0,configs=0;
map<pair<int,int>,array<uint64_t,5>> countBy;
set<string> raw;
int pc(Mask x){return popcount(x);} int first(Mask x){return countr_zero(x);}
void add(int a,int b){assert(a!=b&&!(adj[a]>>b&1));adj[a]|=Mask(1)<<b;adj[b]|=Mask(1)<<a;}
void del(int a,int b){adj[a]^=Mask(1)<<b;adj[b]^=Mask(1)<<a;}
Mask reach(Mask seed,Mask allowed){Mask all=seed,front=seed;while(front){Mask nxt=0;while(front){int v=first(front);front&=front-1;nxt|=adj[v];}front=nxt&allowed&~all;all|=front;}return all;}
bool high(Mask root){Mask seen=root,front=root;while(front){Mask next=0,tmp=front;while(tmp){int v=first(tmp);tmp&=tmp-1;next|=adj[v];}front=next&~seen;seen|=front;Mask s=front;while(s){Mask comp=reach(s&-s,front);s&=~comp;if(pc(comp)<3)continue;bool good=true;Mask q=comp;while(q){int v=first(q);q&=q-1;if(deg[v]!=3||pc(adj[v]&comp)!=2){good=false;break;}}if(good)return true;}}return false;}
// Canonical minimizer: two 6-vertex modules joined at their tips.
// Local labels 0,1,2 form a triangle; 3 attaches to 0,1; 4 to 2;
// 5 is the tip, adjacent to 3,4. A bridge joins the two tips.
bool module(Mask side,int tip){
 if(pc(side)!=6)return false;
 int p[5],k=0;Mask q=side&~(Mask(1)<<tip);
 while(q){p[k++]=first(q);q&=q-1;}
 const int edges[][2]={{0,1},{0,2},{1,2},{0,3},{1,3},{2,4},{3,5},{4,5}};
 do{
  int lab[6]={p[0],p[1],p[2],p[3],p[4],tip};Mask expected[6]={};
  for(auto &e:edges){expected[e[0]]|=Mask(1)<<lab[e[1]];expected[e[1]]|=Mask(1)<<lab[e[0]];}
  bool ok=true;for(int i=0;i<6;++i)if((adj[lab[i]]&side)!=expected[i])ok=false;
  if(ok)return true;
 }while(next_permutation(p,p+5));return false;
}
bool minimizer(){if(n!=12||t!=10)return false;Mask all=(Mask(1)<<n)-1;
 for(int i=0;i<n;++i)for(int j=i+1;j<n;++j)if(adj[i]>>j&1){
  del(i,j);Mask left=reach(Mask(1)<<i,all);add(i,j);
  if(!(left>>j&1)&&module(left,i)&&module(all^left,j))return true;
 }return false;
}
void finish(){for(int i=0;i<n;++i)assert(pc(adj[i])==deg[i]);++leaves;auto &ct=countBy[{n,t}];++ct[1];Mask all=(Mask(1)<<n)-1;if(reach(1,all)!=all)return;++connected;++ct[2];for(int i=0;i<n;++i)if(!high(Mask(1)<<i))return;++passedV;++ct[3];for(int i=0;i<n;++i){Mask q=adj[i]&~((Mask(1)<<(i+1))-1);while(q){int j=first(q);q&=q-1;if(!high((Mask(1)<<i)|(Mask(1)<<j)))return;}}++passedE;++ct[4];assert(2*n+t/2==29&&minimizer());string s;for(int i=0;i<n;++i)for(int j=i+1;j<n;++j)s+=adj[i]>>j&1?'1':'0';if(raw.insert(to_string(n)+":"+s).second){cout<<"WITNESS v="<<n<<" t="<<t<<" total="<<2*n+t/2<<" cycle="<<l<<" edges=";for(int i=0;i<n;++i)for(int j=i+1;j<n;++j)if(adj[i]>>j&1)cout<<i<<"-"<<j<<",";cout<<"\n";}}
// Enumerate residual simple graph with exact degrees. At each step select a
// remaining vertex, choose all its remaining neighbors, then remove it.
void gen(Mask avail);
void pick(int v,Mask cand,int k,Mask chosen,Mask avail){if(k==0){Mask q=chosen;while(q){int w=first(q);q&=q-1;--remd[w];add(v,w);}int old=remd[v];remd[v]=0;gen(avail);remd[v]=old;q=chosen;while(q){int w=first(q);q&=q-1;++remd[w];del(v,w);}return;}if(pc(cand)<k)return;while(cand){int w=first(cand);cand&=cand-1;pick(v,cand,k-1,chosen|(Mask(1)<<w),avail);if(pc(cand)<k)break;}}
void gen(Mask avail){int sum=0,v=-1,maxd=-1;Mask positive=0,q=avail;while(q){int u=first(q);q&=q-1;if(remd[u]<0)return;sum+=remd[u];if(remd[u]>0)positive|=Mask(1)<<u;if(remd[u]>maxd){maxd=remd[u];v=u;}}if(sum==0){finish();return;}if(sum%2||maxd>=pc(positive))return;pick(v,positive&~(Mask(1)<<v),maxd,0,avail&~(Mask(1)<<v));}
void types(int pos,int left,int blocks){if(pos==n){if(left)return;for(int i=l;i<n;++i){remd[i]=deg[i]-pc(adj[i]);if(remd[i]<0)return;}++configs;++countBy[{n,t}][0];gen(((Mask(1)<<n)-1)^((Mask(1)<<l)-1));return;}if(left<0||left>n-pos)return;int a=pc(adj[pos]);if(pos>=l+blocks){ // unused vertices ordered with cubic vertices first
  if(left>0){deg[pos]=3;types(pos+1,left-1,blocks);}else{deg[pos]=2;types(pos+1,0,blocks);}return;
}for(int d=2;d<=3;++d)if(d>=a){deg[pos]=d;types(pos+1,left-(d==3),blocks);}}
void attachments(int i,int blocks){if(i==l){types(l,t-l,blocks);return;}for(int k=0;k<=blocks&&k<outer;++k){int v=l+k;if(k==blocks){add(i,v);attachments(i+1,blocks+1);del(i,v);}else if(pc(adj[v])<3){add(i,v);attachments(i+1,blocks);del(i,v);}}}
int main(){limit=29;int maxn=13;for(n=4;n<=maxn;++n)for(t=0;t<=n;t+=2){if(2*n+t/2>limit||t<6)continue;for(l=3;l<=t&&l<n;++l){outer=n-l;fill(begin(adj),end(adj),0);for(int i=0;i<l;++i){add(i,(i+1)%l);deg[i]=3;}attachments(0,0);}auto ct=countBy[{n,t}];cerr<<"v="<<n<<" t="<<t<<" total="<<2*n+t/2<<" configs="<<ct[0]<<" enumerated="<<ct[1]<<" conn="<<ct[2]<<" vertex="<<ct[3]<<" all="<<ct[4]<<"\n";}
assert(configs==20898&&leaves==3927422&&connected==3638477&&passedV==1442&&passedE==1440&&raw.size()==1440);
cerr<<"TOTAL configs="<<configs<<" enumerated="<<leaves<<" connected="<<connected<<" passedV="<<passedV<<" passedAll="<<passedE<<" unique labeled="<<raw.size()<<"\n";}
