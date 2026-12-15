#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <array>
using namespace std;
using U=__uint128_t;
constexpr int N=17,P=128,H=N-4,T=N*(N-1)/2;
int p,m,x,c,B[N],w[P],live;
int ds[P],nd,reqZ[P],maxZ[P],reqE,pollardY[P],weights[P][P];
U full,rows[P];int pts[P][N];
uint64_t nodes,partialReject,completionNodes,leaves,corReject,packNodes,anchorBranches,energyReject;
bool found;
int pc(U z){return __builtin_popcountll(uint64_t(z))+__builtin_popcountll(uint64_t(z>>64));}
int ctz(U z){assert(z);uint64_t a=z;return a?__builtin_ctzll(a):64+__builtin_ctzll(uint64_t(z>>64));}
U bit(int a){return U(1)<<a;}
U rot(U z,int d){return d?((z<<d)|(z>>(p-d)))&full:z;}
int ch(int a){return a*(a-1)/2;}
int M(int a,int k){return k*ch(a/k)+(a%k)*(a/k);}
int f(int w){int z=0;for(int t=1;t<=w;++t)z=max(z,w+2-t-2*w/t);return z;}
int omitted(int a,U F){
 int z=0;for(int j=0;j<N;++j)if(F&bit(pts[a][j]))z|=1<<j;return z;
}
bool energyBound(U G,U F){
 int g=pc(G),free=x-g;U poss=full^F,avail=poss^G;
 if(free<0)return false;
 int eG=0,upper=0;
 for(int i=0;i<nd;++i){
  int d=ds[i],z=pc(G&rot(G,d));
  int u=min({maxZ[d],z+2*free,pc(poss&rot(poss,d))});
  if(z>maxZ[d]||u<reqZ[d])return false;
  eG+=w[d]*z;upper+=w[d]*u;
 }
 if(upper<reqE)return false;
 if(free==0||eG+pollardY[free]>=reqE)return true;
 int hist[N*N+1]={},degree[P]={},total=0;
 for(U q=G;q;q&=q-1){int g=ctz(q);for(int a=0;a<p;++a)degree[a]+=weights[g][a];}
 for(U q=avail;q;q&=q-1){int v=degree[ctz(q)];assert(v<=N*N);++hist[v];}
 int need=free;
 for(int v=N*N;v>=0&&need;--v){int k=min(need,hist[v]);total+=k*v;need-=k;}
 return need==0&&eG+total+pollardY[free]>=reqE;
}
bool partial(U G,U F,U anc,int used){
 int free=x-pc(G),need=m-pc(anc),remain=N-__builtin_popcount((unsigned)used);
 if(free<0||pc(full^(G|F))<free||need<0)return false;
 U neg=0,blocked=0;
 for(unsigned q=used;q;q&=q-1){int j=__builtin_ctz(q);neg|=bit((p-B[j])%p);}
 for(U q=F;q;q&=q-1)blocked|=rot(neg,ctz(q));
 int hist[N+1]={};
 for(U q=full&~(anc|blocked);q;q&=q-1){
  int a=ctz(q),l=max(pc(rows[a]&F),pc(rows[a]&~G)-free);
  if(l<=remain)++hist[l];
 }
 int sum=0;
 for(int d=0;d<=remain;++d){int n=min(need,hist[d]);sum+=n*d;need-=n;}
 return need==0&&sum<=remain;
}
bool packRec(const vector<int>& masks,int at,int avail,int need){
 ++packNodes;if(need<=0)return true;
 if(__builtin_popcount((unsigned)avail)<2*need)return false;
 int unionm=0,count=0;
 for(int i=at;i<(int)masks.size();++i)if((masks[i]&avail)==masks[i]){
  unionm|=masks[i];++count;
 }
 if(count<need||__builtin_popcount((unsigned)unionm)<2*need)return false;
 for(int i=at;i<(int)masks.size();++i)
  if((masks[i]&avail)==masks[i]&&packRec(masks,i+1,avail^masks[i],need-1))return true;
 return false;
}
bool pack(U X,U anc,int used){
 int need=m-pc(anc),avail=((1<<N)-1)^used;
 U F=full^X;vector<int> masks;int single=0;
 for(int a=0;a<p;++a)if(!(anc&bit(a))){
  int q=omitted(a,F);if(q&used)continue;
  if(!q){--need;continue;}
  if(!(q&(q-1)))single|=q;else masks.push_back(q);
 }
 if(need<=0)return true;
 need-=__builtin_popcount((unsigned)single);
 if(need<=0)return true;
 avail&=~single;
 if(__builtin_popcount((unsigned)avail)<2*need)return false;
 sort(masks.begin(),masks.end(),[](int a,int b){
  int x=__builtin_popcount((unsigned)a),y=__builtin_popcount((unsigned)b);
  return x!=y?x<y:a<b;
 });
 vector<int> keep;
 for(int q:masks)if((q&avail)==q){
  bool dominated=false;for(int z:keep)if((z&q)==z){dominated=true;break;}
  if(!dominated)keep.push_back(q);
 }
 return packRec(keep,0,avail,need);
}
bool corr(U X){
 int sum=0;
 for(int i=0;i<nd;++i){
  int d=ds[i],z=pc(X&rot(X,d));
  if(z<reqZ[d]||z>maxZ[d])return false;sum+=w[d]*z;
 }
 return sum>=reqE;
}
void leaf(U X,U anc,int used){
 ++leaves;if(!corr(X)){++corReject;return;}
 if(pack(X,anc,used)){
  found=true;cout<<"WITNESS "<<p<<" "<<m<<" X=";
  for(int a=0;a<p;++a)if(X&bit(a))cout<<a<<',';
  cout<<'\n'<<flush;
 }
}
void complete(U G,U F,U anc,int used,U avail,int rem){
 if(found)return;++completionNodes;
 if(rem>=2&&!energyBound(G,F|(full^(G|avail)))){++energyReject;return;}
 if(rem==0){leaf(G,anc,used);return;}
 int n=pc(avail);if(n<rem)return;
 if(n==rem){leaf(G|avail,anc,used);return;}
 while(pc(avail)>=rem){
  int j=ctz(avail);U q=bit(j);avail^=q;
  complete(G|q,F,anc,used,avail,rem-1);if(found)return;
 }
}
uint64_t chooseCap(int n,int k,uint64_t cap){
 if(k<0||k>n)return 0;k=min(k,n-k);uint64_t a=1;
 for(int i=1;i<=k;++i){a=a*(n-k+i)/i;if(a>cap)return cap+1;}
 return a;
}
void search(U G,U F,U anc,int used,bool allone){
 if(found)return;++nodes;
 if((G&F)||!partial(G,F,anc,used)){++partialReject;return;}
 if(!energyBound(G,F)){++energyReject;return;}
 int t=pc(anc),e=__builtin_popcount((unsigned)used),free=x-pc(G);
 U avail=full^(G|F);uint64_t combos=chooseCap(pc(avail),free,2000);
 int h=allone?m-1:m-(N-e)/2-1;
 if(combos<=2000||h<t){complete(G,F,anc,used,avail,free);return;}
 vector<pair<int,int>> order;
 for(int a=0;a<p;++a)if(!(anc&bit(a)))order.push_back({-pc(rows[a]&G),a});
 sort(order.begin(),order.end());
 for(int i=h-t;i<(int)order.size();++i){
  int a=order[i].second;U A=anc|bit(a),bad=rows[a]&F;int nb=pc(bad);
  if(nb>1)continue;
  if(!allone&&!bad&&pc(G|rows[a])<=x){++anchorBranches;search(G|rows[a],F,A,used,allone);}
  if(found)return;
  if(pc(G|rows[a])>x+1)continue;
  for(int j=0;j<N;++j)if(!(used>>j&1)){
   U q=bit(pts[a][j]);if((q&G)||(bad&&bad!=q))continue;
   U good=rows[a]^q;if((good&F)||pc(G|good)>x)continue;
   ++anchorBranches;search(G|good,F|q,A,used|(1<<j),allone);
   if(found)return;
  }
 }
}
void solve(){
 x=m+H;c=p-x;full=bit(p)-1;fill(w,w+P,0);
 for(int a=0;a<p;++a){
  rows[a]=0;for(int j=0;j<N;++j){pts[a][j]=(a+B[j])%p;rows[a]|=bit(pts[a][j]);}
 }
 for(int i=0;i<N;++i)for(int j=0;j<i;++j){
  int d=abs(B[i]-B[j]);++w[min(d,p-d)];
 }
 for(int a=0;a<p;++a)for(int b=0;b<p;++b){int d=abs(a-b);weights[a][b]=w[min(d,p-d)];}
 nd=0;bool noF=(m-N+1)*(c-N+1)<=(N-1)*(N-3);
 reqE=T*(m-2)+M(N*(N-3),p-m);
 for(int d=1;d<=p/2;++d)if(w[d]){
  ds[nd++]=d;reqZ[d]=max(2*x-p,m-2+f(w[d]));maxZ[d]=noF?x-1:2*N-5;
 }
 sort(ds,ds+nd,[](int a,int b){return w[a]>w[b];});
 for(int y=0;y<=x;++y){
  int z=0,s=min(y,p-y),base=y-s;
  for(int i=0;i<nd;++i)z+=w[ds[i]]*(base+max(0,s-i-1));
  pollardY[y]=z;
 }
 nodes=partialReject=completionNodes=leaves=corReject=packNodes=anchorBranches=energyReject=0;
 found=false;
 // A zero-deficit row can be translated to a=0.
 search(rows[0],0,bit(0),0,false);
 // If there is no such row, m=n and every column is omitted exactly once.
 // Translate the unique row omitting B[0] to a=0.
 if(m==N&&!found){U q=bit(B[0]);search(rows[0]^q,q,bit(0),1,true);}
 cout<<"CASE "<<p<<" "<<m<<" B=";
 for(int b:B)cout<<b<<',';
 cout<<" nodes="<<nodes<<" partial="<<partialReject<<" anchors="<<anchorBranches
     <<" completions="<<completionNodes<<" leaves="<<leaves<<" corrReject="<<corReject
     <<" packNodes="<<packNodes<<" energyReject="<<energyReject<<" found="<<found<<"\n"<<flush;
 if(found)exit(1);
}
int main(){
 string s;
 while(cin>>s){
  assert(s=="SURV");int W,r;cin>>p>>W>>r>>live;assert(p<128);
  for(int &b:B)cin>>b;
  for(m=N;m<=2*N-4;++m)if(live>>(m-N)&1)solve();
 }
}
