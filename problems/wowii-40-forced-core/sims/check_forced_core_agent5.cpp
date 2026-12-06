#include <cassert>
#include <cstdint>
#include <iostream>
#include <random>
#include <vector>
using namespace std;
using U=uint64_t;
int pc(int x){return __builtin_popcount((unsigned)x);}
struct Stats{U n=0,f=0,inf=0,cyc=0,cap1=0,shared=0,exc=0,strict=0,restore=0,single=0;};
struct Check {
 int s,h,sp; vector<int> nb,cap,load; U forced=~U(0); bool feasible=false;
 void dfs(int i,U edges){
   if(i==s){if(!feasible) forced=edges; else forced&=edges; feasible=true;return;}
   for(int a=0;a<h;++a)if((nb[i]>>a&1)&&load[a]<cap[a]){++load[a];for(int b=a+1;b<h;++b)if((nb[i]>>b&1)&&load[b]<cap[b]){++load[b];dfs(i+1,edges|(U(1)<<(i*h+a))|(U(1)<<(i*h+b)));--load[b];if(feasible && forced==0)break;}--load[a];if(feasible && forced==0)break;}
 }
 int degree(int X,int j){int d=0;for(int i=0;i<s;++i)if(X>>i&1)d+=nb[i]>>j&1;return d;}
 int rho(int X){int sum=0;for(int j=0;j<h;++j)sum+=min(degree(X,j),cap[j]);return sum;}
 void sets(int X,int& D,int& L,int& B){D=L=B=0;for(int j=0;j<h;++j){int d=degree(X,j);if(d>=2)D|=1<<j;if(d==1)L|=1<<j;}for(int i=0;i<s;++i)if((X>>i&1)&&pc(nb[i]&L)>=2)B|=1<<i;}
 bool cert(int X,int D,int B){if(pc(D)+pc(B)>=pc(X))return false;for(int i=0;i<s;++i)if((X>>i&1)&&!(B>>i&1)&&pc(nb[i]&~D)>1)return false;return true;}
 void run(Stats& z){
   ++z.n;cap.assign(h,2);if(sp>=0)cap[sp]=1;load.assign(h,0);dfs(0,0);
   vector<int> tight,bad;for(int X=1;X<(1<<s);++X){int r=rho(X);if(r<2*pc(X))bad.push_back(X);if(r==2*pc(X))tight.push_back(X);}assert(feasible==bad.empty());
   if(!feasible){++z.inf;for(int X:bad){int D,L,B;sets(X,D,L,B);bool ok=cert(X,D,B);for(int j=0;j<h&&!ok;++j)if(D>>j&1)ok=cert(X,D^(1<<j),B);assert(ok);}return;}++z.f;
   U by_hall=0;vector<int>A(s,(1<<s)-1);vector<bool>has(s,false);
   for(int X:tight){for(int i=0;i<s;++i)if(X>>i&1){has[i]=true;A[i]&=X;}for(int j=0;j<h;++j)if(degree(X,j)<=cap[j])for(int i=0;i<s;++i)if((X>>i&1)&&(nb[i]>>j&1))by_hall|=U(1)<<(i*h+j);int D,L,B;sets(X,D,L,B);if(!D)continue;++z.shared;bool ok=cert(X,D,B);for(int j=0;j<h&&!ok;++j)if(D>>j&1)ok=cert(X,D^(1<<j),B);if(!ok){++z.exc;assert(sp>=0&&(D>>sp&1));int stars=0;for(int i=0;i<s;++i)if((X>>i&1)&&!(B>>i&1)&&(nb[i]&L)){++stars;assert((nb[i]&D)==D);}assert(stars==1);}}
   assert(by_hall==forced);
   vector<int> par(s+h);for(int k=0;k<s+h;++k)par[k]=k;auto root=[&](int k){while(k!=par[k])k=par[k];return k;};int cycroot=-1;
   for(int i=0;i<s;++i)for(int j=0;j<h;++j)if(forced>>(i*h+j)&1){int u=root(i),v=root(s+j);if(u==v)cycroot=u;else par[v]=u;}if(cycroot<0)return;++z.cyc;if(sp>=0)++z.cap1;
   int P=0,Q=0,X=0;for(int i=0;i<s;++i)if(root(i)==root(cycroot))P|=1<<i;for(int j=0;j<h;++j)if(root(s+j)==root(cycroot))Q|=1<<j;assert(pc(P)==pc(Q));
   for(int i=0;i<s;++i)if(P>>i&1){assert(has[i]&&rho(A[i])==2*pc(A[i]));X|=A[i];for(int j=0;j<h;++j)if(forced>>(i*h+j)&1)assert(degree(A[i],j)<=cap[j]);}assert(rho(X)==2*pc(X));int D,L,B;sets(X,D,L,B);assert((D&Q)==Q);if(cert(X,D,B)){++z.strict;return;}
   int star=-1;for(int i=0;i<s;++i)if((X>>i&1)&&!(B>>i&1)&&(nb[i]&L)){assert(star==-1);star=i;}if(star>=0){++z.single;assert(!(P>>star&1));assert((nb[star]&Q)!=Q);}bool ok=false;for(int j=0;j<h;++j)if((Q>>j&1)&&cert(X,D^(1<<j),B)){ok=true;break;}assert(ok);++z.restore;
 }
};
void report(string name,Stats z){cout<<name<<" instances="<<z.n<<" feasible="<<z.f<<" infeasible="<<z.inf<<" forced_cycles="<<z.cyc<<" cap1_cycles="<<z.cap1<<" tight_shared="<<z.shared<<" tight_exception="<<z.exc<<" strict_save="<<z.strict<<" restored="<<z.restore<<" singleton_restore="<<z.single<<" PASS"<<endl;}
int main(int argc,char** argv){for(auto [s,h]: vector<pair<int,int>>{{2,5},{3,5},{4,4},{4,5}}){Stats z;for(U bits=0;bits<(U(1)<<(s*h));++bits){vector<int> nb(s);for(int i=0;i<s;++i)nb[i]=(bits>>(i*h))&((1<<h)-1);for(int sp=-1;sp<h;++sp){Check c{s,h,sp,nb};c.run(z);}}report(to_string(s)+"x"+to_string(h),z);}if(argc==1)return 0;mt19937_64 rng(20261206);Stats z;for(int t=0;t<100000;++t){int s=3+rng()%4,h=3+rng()%7;vector<int> nb(s);int p=10+rng()%81;for(int i=0;i<s;++i)for(int j=0;j<h;++j)if(rng()%100<p)nb[i]|=1<<j;Check c{s,h,int(rng()%(h+1))-1,nb};c.run(z);}report("random",z);}
