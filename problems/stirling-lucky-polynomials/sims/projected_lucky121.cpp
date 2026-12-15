// Group-forward exact projected marginal enumerator, A121.
#include <gmpxx.h>
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstring>
#include <fstream>
#include <functional>
#include <iostream>
#include <map>
#include <numeric>
#include <string>
#include <tuple>
#include <vector>
using namespace std;
using u64=uint64_t;using u128=__uint128_t;
using Z=mpz_class;using V=vector<Z>;using Key=tuple<int,int,int>;
const int MAX=28;
u64 C[2*MAX+3][2*MAX+3],ball[2*MAX+3][2*MAX+3];
void init_binom(){for(int n=0;n<=2*MAX+2;n++){C[n][0]=1;for(int j=1;j<=n;j++)C[n][j]=C[n-1][j-1]+C[n-1][j];for(int j=0;j<=n/2;j++)ball[n][j]=C[n][j]-(j?C[n][j-1]:0);}}
Z fact2(int n){Z z=1;for(int i=1;i<=n;i++)z*=2*i-1;return z;}
Z W(int c,int j){Z z=1;for(int i=0;i<j;i++)z*=c-2*i-1;return z;}
string str128(u128 x){string s;do{s.push_back('0'+x%10);x/=10;}while(x);reverse(s.begin(),s.end());return s;}
u128 to128(const Z& z){assert(z>=0&&mpz_sizeinbase(z.get_mpz_t(),2)<=128);u128 u=0;size_t c=0;mpz_export(&u,&c,-1,sizeof(u),0,0,z.get_mpz_t());assert(c<=1);return u;}
class Projector{
public:
 int N,beta;Z B,mask;map<Key,Z> kc,sc,dc;map<pair<int,int>,Z> pc,tc;map<Key,vector<pair<int,Z>>> rc;
 Projector(int n):N(n){
  Z bound=0;for(int s=0;2*s<=N+1;s++){Z v=fact2(N+1-2*s);for(int i=0;i<s;i++)v*=2*(N+1);if(v>bound)bound=v;}
  bound*=(N+2)*(N+2);beta=mpz_sizeinbase(bound.get_mpz_t(),2)+1;B=Z(1)<<beta;mask=B-1;
 }
 const Z& K(int a,int c,int r){assert(a>=2*r&&r>=0&&c>=0&&a+c<=N);Key key={a,c,r};auto it=kc.find(key);if(it!=kc.end())return it->second;Z z=0;if(!c)z=(r==0);else{z=K(a,c-1,r)<<beta;if(c>=2)z+=(c-1)*S(a,c-2,r);if(r)z+=S(a-2,c,r-1);}return kc.emplace(key,move(z)).first->second;}
 const Z& P(int A,int k){static const Z zero=0;if(A<2*k)return zero;auto key=make_pair(A,k);auto it=pc.find(key);if(it!=pc.end())return it->second;Z z=P(A-1,k)+K(A,1,k);return pc.emplace(key,move(z)).first->second;}
 const Z& S(int a,int b,int r){Key key={a,b,r};auto it=sc.find(key);if(it!=sc.end())return it->second;Z z=K(a,b+1,r);for(int t=0;2*t<=b;t++)for(int e=0;e<=r;e++)if(2*(t+e)<=a+b-1)z+=C[t+e][e]*W(b,t)*K(a-2*e,b-2*t,r-e)*P(a+b-1,t+e);return sc.emplace(key,move(z)).first->second;}
 const Z& T(int n,int M){static const Z one=1,zero=0;if(n==0)return one;if(M<=0)return zero;if(M>n)return T(n,n);auto key=make_pair(n,M);auto it=tc.find(key);if(it!=tc.end())return it->second;Z z=0;for(int m=1;m<=M;m++)z+=T(n-1,m);z<<=beta;for(int u=1;u<=min(M,n-1);u++)z+=(n-2+u)*(T(n-1,u)-T(n-1,u-1));for(int r=0;2*r<=n-2-M;r++)z+=(n-2+M)*P(n-2-M,r)*Dagg(n-2,M,r);return tc.emplace(key,move(z)).first->second;}
 const Z& Dagg(int p,int M,int r){Key key={p,M,r};auto it=dc.find(key);if(it!=dc.end())return it->second;int l=p-2*r;assert(l>=M&&M>=0);Z z=T(l,M);for(int j=0;j<r;j++)z*=l+M+2*j;return dc.emplace(key,move(z)).first->second;}
 const vector<pair<int,Z>>& row(int a,int c,int s){assert(a>=0&&c>=1&&s>=0&&2*s<=a+c);Key key={a,c,s};auto it=rc.find(key);if(it!=rc.end())return it->second;V w(N+1);for(int j=0;j<=min(s,c/2);j++){int t=s-j,b=c-2*j;Z z=C[s][j]*W(c,j);if(!b)w[t]+=z;else if(a>=2*t)for(int k=0;2*k<=a-2*t;k++)w[t+k]+=z*K(a-2*t,b,k);}vector<pair<int,Z>> r;for(int t=0;t<=N;t++)if(w[t]!=0)r.emplace_back(t,move(w[t]));return rc.emplace(key,move(r)).first->second;}
 V base(int p,int v,int c,bool leaf){int L=p+c;assert(v>=1&&v<=p+1);V vec((leaf?0:(L-v)/2)+1);for(int e=0;e<=p-v+1;e++)for(int s=0;s<(int)vec.size();s++)for(const auto& [t,w]:row(p-e+1-v,c+e,s))vec[s]+=w*Dagg(p-e,v-1,t);return vec;}
 V extend(const V& prev,int L,int v,int c,bool leaf){assert(v<=L+1);V vec((leaf?0:(L+c-v)/2)+1);for(int s=0;s<(int)vec.size();s++)for(const auto& [t,w]:row(L+1-v,c,s)){assert(t<(int)prev.size());vec[s]+=w*prev[t];}return vec;}
 Z extract(const Z& z,int e){return (z>>(beta*e))&mask;}
 // Enumerate all Q in increasing groups. Hidden lower length p=N-h fixed.
 // D_s vectors are truncated at L-2s>=max current color.
 template<class F> void enumerate(int h,F fn){int p=N-h;assert(h>=1&&h<=N);vector<int> q;q.reserve(h);auto emit=[&](const Z& z){u64 rank=0,mask64=0;for(int i=1;i<=h;i++){int x=N+1+i-q[h-i];assert(x>=2*i&&x<=N+i);rank+=ball[x-1][i];mask64|=u64(1)<<(x-1);}fn(rank,mask64,z);};function<void(int,int,const V&)> rec=[&](int last,int k,const V& vec){if(k==h){emit(vec[0]);return;}int L=p+k;for(int v=last+1;v<=L+1;v++)for(int c=1;c<=h-k;c++){auto next=extend(vec,L,v,c,k+c==h);q.insert(q.end(),c,v);rec(v,k+c,next);q.resize(k);}};for(int v=1;v<=p+1;v++)for(int c=1;c<=h;c++){auto vec=base(p,v,c,c==h);q.assign(c,v);rec(v,c,vec);}}
};
// Files store native little-endian 128-bit exact counts, unscaled.
int main(int argc,char**argv){assert(argc>=5);int N=atoi(argv[1]),h=atoi(argv[2]);string base=argv[3];assert(N>=1&&N<=MAX&&h>=1&&h<=N);init_binom();vector<int> es;for(int i=4;i<argc;i++){int e=atoi(argv[i]);assert(e>=1&&e<=N);es.push_back(e);}u64 count=ball[N+h][h];assert(count>0);Projector P(N);vector<vector<u128>> out(es.size());for(auto& x:out)x.resize(count);vector<unsigned char> seen(count);u64 num=0;Z sum=0;auto start=chrono::steady_clock::now();P.enumerate(h,[&](u64 rank,u64 mask,const Z& z){assert(rank<count&&!seen[rank]);seen[rank]=1;num++;sum+=z;for(int i=0;i<(int)es.size();i++)out[i][rank]=to128(P.extract(z,es[i]));if(num%1000000==0)cerr<<"project n "<<N<<" h "<<h<<" states "<<num<<"/"<<count<<" time "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";});assert(num==count&&sum==P.T(N,N));for(int i=0;i<(int)es.size();i++){u128 s=0;for(auto x:out[i])s+=x;assert(s==to128(P.extract(sum,es[i])));string file=base+".h"+to_string(h)+".e"+to_string(es[i]);FILE*f=fopen(file.c_str(),"wb");assert(f&&fwrite(out[i].data(),sizeof(u128),count,f)==count);fclose(f);cerr<<"PASS n "<<N<<" h "<<h<<" e "<<es[i]<<" total "<<str128(s)<<"\n";}cerr<<"PASS all "<<count<<" prefix polynomials sum exactly; seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";return 0;}
