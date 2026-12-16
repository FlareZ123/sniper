// Exhaustive modular covering certificate for centered elementary scalar.
// Every exponent t>=1 is covered by residues modulo the chosen periods.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
using namespace std;
using I=int64_t;
using W=__int128_t;
static I mod(W a,I q){I x=(I)(a%q);return x<0?x+q:x;}
static I power(I a,I b,I q){I z=1;a%=q;for(;b;b>>=1,a=mod(W(a)*a,q))if(b&1)z=mod(W(z)*a,q);return z;}
static I inv(I a,I n){if(n==1)return 0; I b=n,u=1,v=0;while(b){I t=a/b,r=a-t*b;a=b;b=r;r=u-t*v;u=v;v=r;}assert(a==1);return mod(u,n);}
struct Polynomial{W c,b,e;};
static Polynomial poly(I p,I a){W H=W(a)*(p-a);return {W(p-1)*(W(p)*p*(p-1)+4*W(p+1)*H),-8*W(p-1)*(p+2)*H,16*W(p-1)*H};}
static vector<int> spf;
static vector<pair<I,I>> factor(I n){vector<pair<I,I>> z;while(n>1){I q=spf[n],v=1;do{n/=q;v*=q;}while(n%q==0);z.push_back({q,v});}return z;}
static vector<I> idempotents(I Q,const vector<pair<I,I>>& factors){vector<I> z{0};I M=1;for(auto [q,v]:factors){I n=gcd(v,Q);if(n==1)continue;I mi=inv(M%n,n);size_t N=z.size();for(size_t i=0;i<N;i++){I x=z[i];z[i]=x+M*mod(-W(x)*mi,n);z.push_back(x+M*mod(W(1-x)*mi,n));}M*=n;}assert(M==Q);return z;}
static vector<I> prime_moduli(I period){vector<I> z;for(I d=2;d*d<=period;d++)if(period%d==0){if(spf[d+1]==d+1)z.push_back(d+1);I k=period/d;if(k!=d && spf[k+1]==k+1)z.push_back(k+1);}if(spf[period+1]==period+1)z.push_back(period+1);sort(z.begin(),z.end());return z;}
struct Modulus{I q;vector<I> powers;vector<char> squares;};
static vector<Modulus> base_data(I p,const vector<I>& qs){vector<Modulus> z;for(I q:qs){if(q==p)continue;Modulus m{q,{1},vector<char>(q)};I a=p%q;for(I x=a;x!=1;x=x*a%q)m.powers.push_back(x);for(I x=0;x<q;x++)m.squares[x*x%q]=1;z.push_back(move(m));}sort(z.begin(),z.end(),[](auto& a,auto& b){return a.powers.size()>b.powers.size();});return z;}
struct Cover {I period=1;vector<I> residues{0};};
static Cover cover1(const vector<Modulus>& data,I D,Polynomial f){Cover z;for(const auto& q:data){I c=mod(f.c,q.q),b=mod(f.b,q.q),e=mod(f.e,q.q),d=D%q.q,o=q.powers.size();vector<char> ok(o);I count=0;for(I j=0;j<o;j++){I x=d*q.powers[j]%q.q;ok[j]=q.squares[(c*x*x+b*x+e)%q.q];count+=ok[j];}if(!count){z.residues.clear();return z;}if(count==o)continue;I L=lcm(z.period,o);vector<I> v;for(I t:z.residues)for(I r=t;r<L;r+=z.period)if(ok[r%o])v.push_back(r);z={L,move(v)};if(z.residues.empty())break;}return z;}
// All q-1 divide P. Enumerate every lift of every remaining residue.
// Legendre's criterion includes zero and uses no probabilistic primality tests.
static Cover refine(I p,I D,Polynomial f,Cover z,I P,const vector<I>& qs){assert(P%z.period==0);vector<I> r;for(I t:z.residues)for(I j=t;j<P;j+=z.period)r.push_back(j);for(I q:qs){if(q==p)continue;I c=mod(f.c,q),b=mod(f.b,q),e=mod(f.e,q),d=D%q;size_t j=0;for(I t:r){I x=d*power(p,t%(q-1),q)%q;I v=mod(W(c)*x*x+W(b)*x+e,q);if(power(v,(q-1)/2,q)!=q-1)r[j++]=t;}r.resize(j);if(r.empty())break;}return {P,move(r)};}
int main(int argc,char** argv){I limit=argc>1?atoll(argv[1]):100000;assert(limit<=10000000);const I P1=5040,P2=720720;I cap=max(limit,P2+1);spf.resize(cap+1);for(I n=2;n<=cap;n++)if(!spf[n]){spf[n]=n;if(n*n<=cap)for(I m=n*n;m<=cap;m+=n)if(!spf[m])spf[m]=n;}auto qs1=prime_moduli(P1),qs2=prime_moduli(P2);cout<<"periods "<<P1<<" "<<P2<<" moduli "<<qs1.size()<<" "<<qs2.size()<<endl;
I triples=0,first=0,second=0,remain=0,primecount=0;
for(I p=11;p<=limit;p+=2)if(spf[p]==p){primecount++;auto factors=factor(p-1);auto data=base_data(p,qs1);map<I,vector<I>> cache;
for(I D=3;D*D<=p-2;D+=2){I h=p-1,S=1;for(I g=gcd(D,h);g>1;g=gcd(D,h)){h/=g;S*=g;}I A=D*D*S;if(A>p-2)continue;I Q=(p-1)/gcd(p-1,(D-1)*(D-2)),g=gcd(A,Q),M=Q/g;auto it=cache.find(Q);if(it==cache.end())it=cache.emplace(Q,idempotents(Q,factors)).first;I iA=inv(A/g%M,M);
for(I r:it->second){if(r%g)continue;I j=mod(W(r/g)*iA,M);if(!j)j=M;for(I a=A*j;a<=p-2;a+=A*M){assert(a>=2&&a%A==0&&mod(W(a)*(a-1),Q)==0);triples++;auto f=poly(p,a);auto z=cover1(data,D,f);if(z.residues.empty()){first++;continue;}z=refine(p,D,f,move(z),P2,qs2);if(z.residues.empty()){second++;continue;}remain++;cout<<"SURVIVOR "<<p<<" "<<D<<" "<<a<<" "<<z.period<<" "<<z.residues.size();for(auto r:z.residues)cout<<" "<<r;cout<<endl;}}}
if(p%10000<100)cout<<"p "<<p<<" triples "<<triples<<" first "<<first<<" second "<<second<<" remain "<<remain<<endl;}
assert(triples==first+second+remain);cout<<"COMPLETE limit="<<limit<<" primes="<<primecount<<" triples="<<triples<<" first="<<first<<" second="<<second<<" survivors="<<remain<<endl;return remain?1:0;}
