#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
#include <map>
#include <set>
#include <array>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std; using boost::multiprecision::cpp_int; using ll=long long;
int mod(ll a,int p){int z=a%p;return z<0?z+p:z;}
vector<int> primes(int lim){vector<bool>a(lim+1,true);a[0]=a[1]=false;for(int i=2;i*i<=lim;i++)if(a[i])for(int j=i*i;j<=lim;j+=i)a[j]=false;vector<int>v;for(int i=2;i<=lim;i++)if(a[i])v.push_back(i);return v;}
vector<int> inverses(int p){vector<int>v(p);v[1]=1;for(int i=2;i<p;i++)v[i]=p-(ll)(p/i)*v[p%i]%p;return v;}
vector<int> widths(int R,int S,int L,const vector<int>&inv){set<int>w;for(int i=1;i<=L;i++)for(int j=1;j<=L;j++)if(gcd(i,j)==1){int m=mod(-(ll)i*inv[j],R);if(m>=2&&m<=L&&(i+j)%S!=0)w.insert(i+j);}return vector<int>(w.begin(),w.end());}
struct Stats{ll orders=0,sizes=0,ori=0,slope=0,aggregate=0,moment=0,vector=0,xsurv=0;ll moment_rows=0,all_rows=0,max_terms=0;};
struct Term{int j,l;};
vector<Term> terms(int n,int R,int S,int k,int r){vector<Term>v;int i=0;for(int j=1;j<k;j++){i+=r;if(i>=n)i-=n;if(i+j>k||j%R==0||j%S==0)continue;int l=(k+1-i-j)%R;v.push_back({j%R,l});}return v;}
// First and second moments of the coefficient vector, only when C<S.
bool moments(const vector<Term>&v,int R,const vector<int>&iv,vector<int>&xs){ll M1=0,M0=0,Q2=0,Q1=0,Q0=0;for(auto [j,l]:v){int u=iv[j],t1=(ll)l*(l-1)/2%R,t2=(ll)l*(l-1)*(2*l-1)/6%R;M1=(M1+(ll)l*u)%R;M0=(M0+(ll)t1*u)%R;ll u2=(ll)u*u%R;Q2=(Q2+(ll)l*u2)%R;Q1=(Q1+(ll)2*t1*u2)%R;Q0=(Q0+(ll)t2*u2)%R;}
vector<int>y;for(int x:xs)if(mod(x*M1-M0,R)==0&&mod((ll)x*x*Q2-x*Q1+Q0,R)==0)y.push_back(x);xs.swap(y);return xs.empty();}
bool vector_test(const vector<Term>&v,int R,int S,const vector<int>&iv,vector<int>&xs){vector<int>y,c(R);for(int x:xs){fill(c.begin(),c.end(),0);for(auto [j,l]:v){int z=x*iv[j]%R;for(int h=0;h<l;h++){c[z]++;z-=iv[j];if(z<0)z+=R;}}bool ok=true;for(int z=1;z<R;z++)if((c[z]-c[0])%S!=0){ok=false;break;}if(ok)y.push_back(x);}xs.swap(y);return xs.empty();}
void test(int R,int S,int k,const vector<int>&iv,Stats&st){int n=R*S,L=(n-1)/k;for(int i=1;i<=L;i++)for(int j=1;j<=L;j++){int w=i+j,T=k/w;if(w%S==0||T==0||T>=min(R,S)||mod(2LL*(k+1)-(ll)w*(T+1),R)==0)continue;int m=mod(-(ll)i*iv[j],R);if(m>=2&&m<=L&&gcd(i,j)==1)return;}st.slope++;
vector<int>roots;for(int m=2;m<=L;m++)for(int r=R-m;r<n;r+=R){int d=r%S;if(d!=0&&d!=S-1)roots.push_back(r);}
for(int r:roots){auto v=terms(n,R,S,k,r);ll C=v.size(),M=0;for(auto t:v)M+=t.l;int c=0;while(((ll)R*c-M)%S!=0)c++;if(c>C||M<(ll)R*c||M>(ll)R*(c+(C-c)/S*S))return;}
st.aggregate++;
vector<int>xs(R);iota(xs.begin(),xs.end(),0);
for(int r:roots){auto v=terms(n,R,S,k,r);st.all_rows++;if((int)v.size()<S){st.moment_rows++;if(moments(v,R,iv,xs))return;}}
st.moment++;
for(int r:roots){auto v=terms(n,R,S,k,r);st.max_terms=max(st.max_terms,(ll)v.size());if(vector_test(v,R,S,iv,xs))return;}
st.vector++;st.xsurv+=xs.size();cerr<<"SURV "<<R<<' '<<S<<' '<<k<<" xs="<<xs.size()<<'\n';}
int main(){Stats st;auto pp=primes(2595);map<int,vector<int>> inv;for(int p:pp)inv[p]=inverses(p);
for(int p:pp)if(p>=5&&p<173)for(int q:pp)if(q>p&&q<15*p){int n=p*q,K=(n-3)/2;bool seen=false;cpp_int D=1;for(int l=1;l<=(q-1)/2;l++){if(l>1)D=D*(q-2-l)/(l-1);
if(D>cpp_int(5608)*K*(K+1))break;for(int k=max(q,p*l);k<=min(K,p*(l+1)-1);k++)if(D<=cpp_int(5608)*k*(k+1)){seen=true;st.sizes++;for(int R:{p,q}){st.ori++;test(R,n/R,k,inv[R],st);}}}if(seen)st.orders++;}
cout<<"orders="<<st.orders<<" sizes="<<st.sizes<<" orientations="<<st.ori<<" after_slope="<<st.slope<<" after_aggregate="<<st.aggregate<<" after_moments="<<st.moment<<" after_vector="<<st.vector<<" target_survivors="<<st.xsurv<<" moment_rows="<<st.moment_rows<<" all_rows="<<st.all_rows<<" max_terms="<<st.max_terms<<'\n';}
