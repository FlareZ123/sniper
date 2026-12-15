// Exact rational regression for arbitrary common phase, finite orbit m<=q+1.
// This checks analytic formulas and sampled inequalities, not the real theorem.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <queue>
#include <random>
#include <set>
#include <tuple>
#include <vector>
using namespace std;
using I=long long; using W=__int128_t;
struct Orbit {
 int q,m,p; vector<I> freq,Delta; vector<int> G,H;
 Orbit(int q_,int m_,int p_):q(q_),m(m_),p(p_),freq(m),Delta(m),G(q),H(m){
  set<int>S;for(int n=0;n<q;n++){
   S.insert(n*p%m);for(auto it=S.begin();it!=S.end();it++){
    auto jt=next(it);int g=(jt==S.end()?*S.begin()+m:*jt)-*it;
    G[n]=max(G[n],g);for(int d=0;d<g;d++)freq[d]++;
   }
  }
  assert(accumulate(freq.begin(),freq.end(),I(0))==I(q)*m);
  if(m>1){int pp=1;while(p*pp%m!=1)pp++;set<int>B;I oldQ=0;
   for(int j=1;j<=m;j++){
    B.insert((j-1)*pp%m);I Q=0;int big=0;
    for(auto it=B.begin();it!=B.end();it++){
     auto jt=next(it);int g=(jt==B.end()?*B.begin()+m:*jt)-*it;
     Q+=I(g)*(g-1)/2;big=max(big,g);
    }
    if(j<m)H[j]=big;
    if(j>1){Delta[j-1]=oldQ-Q;assert(Delta[j-1]==freq[j-1]);}
    oldQ=Q;
   }
  }
 }
};
// mu = M/(2*q*m*L^2), D = D/(q*L).
struct Result{I M,D;};
Result exact(const Orbit&o,int L,int h,int phi){
 const int q=o.q,m=o.m; vector<I> val(m),top(m);I M=0,D=0;
 if(h>=L){
  for(int j=0;j<m;j++){
   I lo=min(j*L,h-phi),hi=min(j*L,h+L-phi);
   val[j]=phi*hi+(L-phi)*lo;
   top[j]=max(I(phi)+hi,I(L)+lo);
  }
  // Direct forward histogram and independent inverse-orbit duality.
  I C=0,Cdual=0;for(int j=0;j<m;j++)C+=o.freq[j]*val[j];
  for(int j=1;j<m;j++)Cdual+=o.Delta[j]*val[j];assert(C==Cdual);
  M=I(q)*m*L*L+I(q-1)*h*m*L+2*C;
  for(int n=0;n<q;n++)D=max(D,I(n)*h+I(q)*top[o.G[n]-1]);
  I Ddual=I(q-1)*h+I(q)*L;for(int j=1;j<m;j++)Ddual=max(Ddual,I(o.H[j]-2)*h+I(q)*top[j]);assert(D==Ddual);
  if(m>=3 && h<=L*(m-2)){
   int k=(h-phi+L-1)/L,eta=k*L-(h-phi),nu=max(0,k*L-h);
   assert(1<=k&&k<=m-2&&0<=eta&&eta<L&&0<=nu&&nu<L);
   I e=min(I(phi)*eta,I(L-phi)*(L-eta));assert(4*e<=I(L)*L-I(nu)*nu);
   for(int j=1;j<m;j++)assert(top[j]*L-val[j]==I(L)*L-(j==k?e:0));
   I t=q-m,X=t*(2*m-q-6)-3;
   assert(D>=I(q)*(L+h));
   // Basic dual cubic plus one exceptional cap loss; then disjunctive scalar bound.
   I B=q*q-1;W lhs=W(h)*X*L*m+W(6)*e*o.Delta[k]*q;
   bool simple=lhs<W(B)*L*L*m;
   bool refined=h>=3*(L+nu)&&I(h)*t>=I(nu)*m+I(L)*(6-t);
   assert(simple||refined);
   if(refined){assert(t>=1&&m<q);int K=k+1;
    // Refined envelope (11) in units with h real h/L, a=h/(qL).
    // Compare 6*q*m*L^2*K? Direct cross-multiplied version below.
    I d=D-I(q)*L-I(q)*h;assert(d>=0);
    // M0=1/2+(q-1)a/2+K(m-1)(m+4)/(6qm), c=K(m-1)L/(2hm).
    W den=W(6)*q*m*L*h;
    W num=den/2+W(3)*(q-1)*h*h*m+W(K)*(m-1)*(m+4)*L*h+W(3)*K*(m-1)*L*d;
    assert(W(M)*den<=num*W(2)*q*m*L*L);
   }
  }
 }else{
  // All zero-component cycles retained exactly via unit-circle one-jump distances.
  vector<int> f(L),b(L);for(int s=0;s<L;s++){
   f[s]=s;for(int k=1;k*h<L;k++)f[s]=min(f[s],k*h+(s-(k*phi)%L+L)%L);
  }
  for(int s=0;s<L;s++)b[s]=h+f[(s-phi+L)%L];
  for(int j=0;j<m;j++)for(int s=0;s<L;s++){
   I v=min(s+j*L,b[s]);val[j]+=v;top[j]=max(top[j],v+1);
  }
  I C=0;for(int j=0;j<m;j++)C+=o.freq[j]*val[j];
  M=I(q-1)*h*m*L+I(q)*m*L+2*C;
  for(int n=0;n<q;n++)D=max(D,I(n)*h+I(q)*top[o.G[n]-1]);
 }
 assert(M>0&&D>0);
 // General 2/3 bound; sharper R_q except q=1 and the known q=m=2 exception.
 assert(W(3)*M<=W(4)*m*L*D);
 if(q>=2&&!(q==2&&m==2)){
  W left=W(6)*q*q*M,right=W(2)*m*L*D*(4*I(q)*q-1);
  assert(left<=right);
  bool eq=(m==q&&h==m*L&&(o.p==1||o.p==m-1));
  assert((left==right)==eq);
 }
 return {M,D};
}
void dijkstra_check(const Orbit&o,int L,int h,int phi,Result R){
 int q=o.q,m=o.m,N=m*q*L,V=q*N,u=phi,v=(phi+o.p*q*L)%N;
 vector<int>d(V,INT32_MAX);priority_queue<pair<int,int>,vector<pair<int,int>>,greater<pair<int,int>>>pq;
 d[0]=0;pq.push({0,0});while(!pq.empty()){
  auto [dist,z]=pq.top();pq.pop();if(dist!=d[z])continue;
  int a=z/N,b=z%N;
  auto relax=[&](int w,int cost){if(dist+cost<d[w]){d[w]=dist+cost;pq.push({d[w],w});}};
  relax(a*N+(b+1)%N,1);relax(((a+1)%q)*N+(b+u)%N,h);relax(((a+1)%q)*N+(b+v)%N,h);
 }
 I sum=accumulate(d.begin(),d.end(),I(0));int D=*max_element(d.begin(),d.end())+1;
 assert(D==R.D);assert(2*sum+V==R.M*I(q)*q);
}
int main(){
 I cases=0,graphs=0,orbits=0;const int L=8;
 for(int q=1;q<=14;q++)for(int m=1;m<=q+1;m++)for(int p=0;p<m;p++)if(gcd(p,m)==1){
  Orbit o(q,m,p);orbits++;
  for(int h=1;h<=m*L+L;h++)for(int phi=0;phi<L;phi++){exact(o,L,h,phi);cases++;}
 }
 mt19937 rng(1206099);for(int it=0;it<8000;it++){
  int q=2+rng()%100,m=1+rng()%(q+1),p=rng()%m;while(gcd(p,m)!=1)p=rng()%m;
  Orbit o(q,m,p);int L2=2+rng()%60,h=1+rng()%(m*L2+L2),phi=rng()%L2;exact(o,L2,h,phi);cases++;orbits++;
 }
 for(int q=1;q<=5;q++)for(int m=1;m<=q+1;m++)for(int p=0;p<m;p++)if(gcd(p,m)==1){
  Orbit o(q,m,p);int L3=4;for(int h=1;h<=m*L3+1;h++)for(int phi=0;phi<L3;phi++){
   auto R=exact(o,L3,h,phi);dijkstra_check(o,L3,h,phi,R);graphs++;
  }
 }
 // A18 rational witness in scaled period two: h=3/2, phi=3/4.
 auto z=exact(Orbit(2,2,1),4,6,3);assert(z.M*64==I(71)*2*2*2*4*4);assert(z.D*4==I(7)*2*4);
 cout<<"PASS: "<<cases<<" exact parameter cases, "<<orbits<<" forward/inverse profiles, "<<graphs<<" independent full-grid Dijkstra replays.\n";
}
