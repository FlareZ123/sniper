// Exact Walsh meet-in-the-middle certificate.
#include <bits/stdc++.h>
#ifdef __BMI2__
#include <immintrin.h>
#endif
using namespace std;
using U=uint64_t;
constexpr U MASK=0x7777777777777777ull, GUARD=0x8888888888888888ull;
constexpr U COMP=0x4444444444666667ull;
U add(U a,U b){return (a+b)&MASK;}
U sub(U a,U b){return (a+GUARD-b)&MASK;}
unsigned compact(U a){
#ifdef __BMI2__
 return _pext_u64(a,COMP);
#else
 unsigned r=0,j=0;
 for(U m=COMP;m;m&=m-1,j++){U b=m&-m;if(a&b)r|=1u<<j;}
 return r;
#endif
}
// 16 residue fields, all modulo 8: constant, 5 linear, 10 quadratic.
U key(int h,int a){
 unsigned z=unsigned(a)&7;U r=z;int t=1;
 for(int i=0;i<5;i++,t++)if(h>>i&1)r|=U((2*z)&7)<<(4*t);
 for(int i=0;i<5;i++)for(int j=i+1;j<5;j++,t++)
   if((h>>i&1)&&(h>>j&1))r|=U((4*z)&7)<<(4*t);
 return r;
}
int sg(int q,int h){return __builtin_parity(q&h)?-1:1;}
static vector<int> heads(1<<23,-1);
long long kk=0, matched=0, feasible=0, good=0;
void solve(const vector<int>& F,const vector<int>&Z,const vector<int>&K,
           const vector<int>&S,int Q){
 vector<pair<int,int>> v;U target=3;
 for(int h=1;h<32;h++){
   if(find(K.begin(),K.end(),h)!=K.end())target=sub(target,key(h,-1));
   else if(Z[h]!=1)v.emplace_back(h,(Z[h]-1)/4);
 }
 int m=v.size(),n=m/2,r=m-n;vector<U>a(m);
 for(int i=0;i<m;i++)a[i]=key(v[i].first,v[i].second);
 vector<int> next(1<<r),touched;vector<U> right(1<<r);
 for(int j=0;j<(1<<r);j++){
   if(j){int b=j&-j;right[j]=add(right[j-b],a[n+__builtin_ctz(b)]);}
   unsigned k=compact(right[j]);if(heads[k]<0)touched.push_back(k);
   next[j]=heads[k];heads[k]=j;
 }
 vector<U> left(1<<n);
 for(int i=0;i<(1<<n);i++){
   if(i){int b=i&-i;left[i]=add(left[i-b],a[__builtin_ctz(b)]);}
   unsigned k=compact(sub(target,left[i]));
   for(int j=heads[k];j>=0;j=next[j]){
     matched++;int mask=i|(j<<n);int X[32];fill(X,X+32,1);X[0]=21;
     for(int h:K)X[h]=-3;
     for(int l=0;l<m;l++)if(mask>>l&1)X[v[l].first]=Z[v[l].first];
     int x[32],y[32],energy=0,da=0,db=0;bool ok=1;
     for(int q=0;q<32;q++){
       int t=0;for(int h=0;h<32;h++)t+=X[h]*sg(q,h);
       if(t%32||t<0||t>32*S[q]){ok=0;break;}
       x[q]=t/32;y[q]=S[q]-x[q];energy+=x[q]*x[q]+y[q]*y[q];
       if(x[q]<=2)da+=x[q];if(y[q]<=2)db+=y[q];
     }
     if(!ok)continue;assert(energy==Q);feasible++;
     if(da>18||db>22||da*db>16)continue;
     for(int q=0;q<32;q++){
       int t=0;for(int l=0;l<32;l++)t+=x[l]*y[l^q];
       assert(t==16+F[q]);
     }
     good++;
   }
 }
 for(unsigned k:touched)heads[k]=-1;
}
int main(){
 const int N=32;vector<int> F(N);int id=0;
 while(cin>>F[0]){
   for(int j=1;j<N;j++)assert(bool(cin>>F[j]));
   vector<int>Z(N);int f=0,mass=0,sx=0;
   for(int q=0;q<N;q++){
     assert(F[q]>=0);mass+=F[q];if(F[q]&1)sx^=q;f+=F[q]*F[q];
     for(int h=0;h<N;h++)Z[h]+=F[q]*sg(q,h);
   }
   assert(mass==13&&sx==0&&f>=65);
   vector<int> H;for(int h=1;h<N;h++)if(Z[h]==9)H.push_back(h);
   assert(H.size()<=24);int sums[N]={},prev=0;
   for(int i=0;i<(1<<H.size());i++){
     int m=i^(i>>1);
     if(i){
       int d=m^prev,j=__builtin_ctz(d),sign=(m&d)?1:-1;int h=H[j];
       for(int q=0;q<N;q++)sums[q]+=sign*sg(q,h);
     }
     prev=m;int k=__builtin_popcount(m);
     if(k%2||f-2*k+29<94)continue;
     int Q=f-2*k+29,E=0,lo=0;bool ok=1;vector<int>S(N);
     for(int q=0;q<N;q++){
       int s=F[q]+(q==0)+1-sums[q]/2;
       if(s<0){ok=0;break;}
       S[q]=s;E+=s*s;lo+=(s*s+1)/2;
     }
     if(ok&&Q<=E&&Q>=lo){
       kk++;vector<int>K;
       for(int l=0;l<(int)H.size();l++)if(m>>l&1)K.push_back(H[l]);
       solve(F,Z,K,S,Q);
     }
   }
   id++;
 }
 cout<<"SUMMARY "<<id<<" "<<kk<<" "<<matched<<" "<<feasible<<" "<<good<<endl;
 assert(id==95&&kk==76458&&matched==3520192&&feasible==6100&&good==0);
}
