// Independent exact bounded census: integer ratio bounds, terminal sum/product lattice,
// quotient-agnostic transform CRT, and exact known-product completion.
// g++ -O3 -march=native -std=c++17 -fopenmp census.cpp -o census
#include <bits/stdc++.h>
#include <omp.h>
using namespace std; using U=__uint128_t; using I=__int128_t; using V=uint64_t;
U N; vector<uint32_t> primes; vector<bool> isp;
string dec(U v){if(!v)return "0";string s;while(v){s+=char('0'+v%10);v/=10;}reverse(s.begin(),s.end());return s;}
U parse(string s){U x=0;for(char c:s){if(c<'0'||c>'9')throw runtime_error("integer");x=10*x+c-'0';}return x;}
U gcdU(U a,U b){while(b){U t=a%b;a=b;b=t;}return a;}
U mulmod(U a,U b,U m){a%=m;b%=m;if(!a||!b)return 0;if(a<=~U(0)/b)return a*b%m;U v=0;while(b){if(b&1)v=(v>=m-a?v-(m-a):v+a);b>>=1;if(b)a=(a>=m-a?a-(m-a):a+a);}return v;}
U inv(U a,U m){if(m==1)return 0;I t=0,z=1;U b=m;a%=m;while(a){U q=b/a,r=b%a;b=a;a=r;I w=t-I(q)*z;t=z;z=w;}if(b!=1)throw runtime_error("inverse");if(t<0)t+=I(m);return U(t);}
U powU(U x,int r){U y=1;while(r--)y*=x;return y;}
bool powerle(U x,int r,U m){U a=1;while(r--){if(x&&a>m/x)return false;a*=x;}return a<=m;}
V root(U m,int r){V x=V(powl((long double)m,1.L/r));while(!powerle(x,r,m))--x;while(powerle(U(x)+1,r,m))++x;return x;}
U ceildiv(U a,U b){return a/b+(a%b!=0);}
U firstres(U l,U a,U m){U b=l%m;return l+(a>=b?a-b:m-(b-a));}
size_t lb(V x){return lower_bound(primes.begin(),primes.end(),x)-primes.begin();}
size_t ub(V x){return upper_bound(primes.begin(),primes.end(),x)-primes.begin();}
bool comp(U A,U B,V q){return B%q!=0&&gcdU(A,2*U(q)-1)==1;}
struct State{U A=1,B=1;V L=2,H=0;int k=0,r=0;array<V,20> p{};int len=0;};
struct Stats{U nodes=0,terminal=0,prime=0,sum=0,product=0,transform=0,known=0,hits=0;void add(const Stats&s){nodes+=s.nodes;terminal+=s.terminal;prime+=s.prime;sum+=s.sum;product+=s.product;transform+=s.transform;known+=s.known;hits+=s.hits;}};
thread_local Stats st; vector<State> tasks; array<Stats,20> total;
V step(const State&s){return s.len&&s.p[0]!=2?8:2;}
V residue(const State&s){return step(s)==8?2:0;}
bool validc(const State&s,V c){return c%step(s)==residue(s)&&gcdU(c,s.B)==1&&(!s.len||c%3!=0||s.p[0]==3);}
void hit(const State&s,V c,U x,U y){if(x>=y||x>UINT64_MAX||x>=isp.size()||!isp[V(x)]||y<=11||y%2==0||y%3==0||y%5==0||y%7==0||y%11==0)return;if(s.A*x*y>N||s.B*(2*x-1)*(2*y-1)+1!=U(c)*s.A*x*y)throw runtime_error("bad hit");++st.hits;
#pragma omp critical
{cout<<"HIT "<<s.k<<" c="<<c<<" n="<<dec(s.A*x*y)<<" factors=";for(int i=0;i<s.len;i++)cout<<s.p[i]<<",";cout<<dec(x)<<","<<dec(y)<<endl;}}
State extend(State s,V p){s.A*=p;s.B*=2*U(p)-1;s.p[s.len++]=p;--s.r;return s;}
// Check the known product, using exact roots or the smallest prime divisor.
void known(State s,V c,U Q,U T){++st.known;if(s.r==2){if(4*s.B<=U(c)*s.A)return;U d=(4*s.B-U(c)*s.A)/2,C=(s.B+1)/2;if(!d)return;U z=d*Q+C;if(z%s.B)return;U S=z/s.B;if(S%2||S<4)return;U half=S/2;if(half>Q||half*half<Q)return;U disc=half*half-Q;V a=root(disc,2);if(U(a)*a!=disc||!a||half<=a)return;U x=half-a,y=half+a;if(s.len&&x<=s.p[s.len-1])return;if((2*x-1)*(2*y-1)!=T)return;hit(s,c,x,y);return;}
V l=s.len?s.p[s.len-1]+1:2,h=root(Q,s.r);h=min<V>(h,isp.size()-1);for(size_t i=lb(l),e=ub(h);i<e;i++){V q=primes[i];if(Q%q)continue; // a genuine suffix has no smaller prime divisor; cannot skip it
if(!comp(s.A,s.B,q)||gcdU(c,2*U(q)-1)!=1||T%(2*U(q)-1))return;
known(extend(s,q),c,Q/q,T/(2*U(q)-1));return;}}
// Exact q interval via increasing ratio at q repeated r times, and strictly
// increasing consecutive-integer product lower bound. No floating acceptance.
bool lower_test(State&s,V q,V c){U Q=1,T=1;for(int j=0;j<s.r;j++){V z=q+j;if(Q>N/s.A/z)return false;Q*=z;T*=2*U(z)-1;}return s.B*T+1<=U(c)*s.A*Q;}
V upper_q(State&s,V l,V h,V c){if(l>h||!lower_test(s,l,c))return 0;while(l<h){V m=l+(h-l+1)/2;if(lower_test(s,m,c))l=m;else h=m-1;}return l;}
void terminal(State s,V c){++st.terminal;U A=s.A,B=s.B,Qmax=N/A;if(4*B<=U(c)*A)return;U D=4*B-U(c)*A,d=D/2,C=(B+1)/2;V last=s.p[s.len-1];U lu=max<U>(last+1,2*B/D+1),hu=min<U>(root(Qmax,2),(4*B-1)/D);if(lu>hu)return;V l=V(lu),h=V(hu);auto ordered=[&](V x){return D*x*x+B+1<4*B*x;};auto fit=[&](V x){return U(x)*(2*B*x-B-1)<=Qmax*(D*x-2*B);};if(!ordered(l))return;if(!ordered(h)){V a=l,b=h;while(b-a>1){V m=a+(b-a)/2;if(ordered(m))a=m;else b=m;}h=a;}if(!fit(h))return;if(!fit(l)){V a=l,b=h;while(b-a>1){V m=a+(b-a)/2;if(fit(m))b=m;else a=m;}l=b;}if(h>=isp.size())throw runtime_error("terminal sieve");
U qlo=ceildiv(U(h)*(2*B*h-B-1),D*h-2*B),qhi=min(Qmax,U(l)*(2*B*l-B-1)/(D*l-2*B));if(qlo>qhi)return;
// Sum S=2t. Exact S(x)=x+y decreases as x increases on ordered interval.
U tlo=ceildiv(U(h)*(D*h-2*B)+2*B*h-B-1,2*(D*h-2*B)),thi=(U(l)*(D*l-2*B)+2*B*l-B-1)/(2*(D*l-2*B));
if(tlo>thi)return;
// dxy = 2Bt-C; since xy odd, 2Bt=C+d (mod 2d).
if((C+d)%2)return;U sr=d==1?0:mulmod((C+d)/2,inv(B,d),d);U sf=firstres(tlo,sr,d);U sc=sf>thi?0:1+(thi-sf)/d;
// c A xy=1 mod B, and xy odd. (B odd.)
U qr=inv(U(c)*A,B);if(qr%2==0)qr+=B;U qm=2*B,qf=firstres(qlo,qr,qm);U qc=qf>qhi?0:1+(qhi-qf)/qm;
size_t a=lb(l),b=ub(h);U pc=b-a;if(!pc||!sc||!qc)return;
if(sc<=qc&&sc<=pc){for(U t=sf;t<=thi;t+=d){++st.sum;U z=2*B*t-C;if(z%d)throw runtime_error("sum congruence");U Q=z/d;if(Q<qlo||Q>qhi||Q%2==0||Q>t*t)continue;U disc=t*t-Q;V z0=root(disc,2);if(U(z0)*z0!=disc||!z0||t<=z0)continue;U x=t-z0,y=t+z0;if(x<l||x>h)continue;hit(s,c,x,y);}}
else if(qc<=pc){for(U Q=qf;Q<=qhi;Q+=qm){++st.product;U z=d*Q+C;if(z%(2*B))continue;U t=z/(2*B);if(t<tlo||t>thi||Q>t*t)continue;U disc=t*t-Q;V z0=root(disc,2);if(U(z0)*z0!=disc||!z0||t<=z0)continue;U x=t-z0,y=t+z0;if(x<l||x>h)continue;hit(s,c,x,y);}}
else{for(size_t i=a;i<b;i++){++st.prime;V x=primes[i];U num=2*B*x-B-1,den=D*x-2*B;if(num%den)continue;hit(s,c,x,num/den);}}}
void search(State s,bool split){if(split&&s.len==3){tasks.push_back(s);return;}++st.nodes;U A=s.A,B=s.B,M=N/A;int r=s.r;V prev=s.len?s.p[s.len-1]:1;V cap=root(M,r);if(cap<=prev)return;
// First individually compatible primes yield necessary exact product/ratio bounds.
U Qmin=1,Tmin=1;V first=0;int got=0;for(size_t i=lb(prev+1);i<primes.size()&&got<r;i++){V q=primes[i];if(!comp(A,B,q))continue;if(!first)first=q;if(Qmin>M/q)return;Qmin*=q;Tmin*=2*U(q)-1;++got;}if(got<r)throw runtime_error("lookahead");
V L=max<U>(s.L,B*Tmin/(A*Qmin)+1),H=min<U>(s.H,((B<<r)-1)/A);V t=cap+(powU(cap,r)<M);U num=B*powU(2*U(t)-1,r),den=A*powU(t,r),hh=num/den,rem=num%den;if(A*Qmin<=den/(den-rem))++hh;H=min<U>(H,hh);V sp=step(s),re=residue(s);L+=((re+sp-L%sp)%sp);if(H<re)return;H-=(H-re)%sp;while(L<=H&&!validc(s,L))L+=sp;while(L<=H&&!validc(s,H)){if(H<sp)return;H-=sp;}if(L>H)return;s.L=L;s.H=H;
if(r==2){for(V c=L;c<=H;c+=sp)if(validc(s,c))terminal(s,c);return;}
// Terminate a subtree by exact transform CRT when the entire interval is short.
// B*T+1=0 mod A, T=1 mod4 (all suffix primes odd, since prefix nonempty).
if(s.len>=2){U lo=max(Tmin,ceildiv(U(L)*A*Qmin-1,B)),hi=min(powU(2*U(t)-1,r),(U(H)*N-1)/B);if(lo>hi)return;U z=(A-inv(B,A))%A,mod=A*(4/gcdU(A,4));while(z%4!=1)z+=A;if(z>=mod)z%=mod;U f=firstres(lo,z,mod);U count=f>hi?0:1+(hi-f)/mod;if(!count)return;
// Only use known-product completion when there are few candidates and the
// potential prime-factor scans are bounded. Threshold changes cost only.
if(count<=4&&cap<=2000000){for(U T=f;T<=hi;T+=mod){++st.transform;U W=(B*T+1)/A;for(V c=L;c<=H;c+=sp){if(!validc(s,c)||W%c)continue;U Q=W/c;if(Q<Qmin||Q>M)continue;known(s,c,Q,T);}}return;}}
// From the strict limit with all other primes infinite and Bernoulli lower
// bound, smallest q is in this interval, using L and H conservatively.
U DL=(B<<r)-U(L)*A,DH=(B<<r)-U(H)*A;U left=max<U>(first,(B<<(r-1))/DL+1),right=min<U>(cap,(r*(B<<(r-1))-1)/DH);if(left>right)return;V l=V(left),h=upper_q(s,l,V(right),H);if(!h)return;if(h>=isp.size())throw runtime_error("prefix sieve");
for(size_t i=lb(l),e=ub(h);i<e;i++){V q=primes[i];if(!comp(A,B,q))continue;if(L==H&&(gcdU(L,2*U(q)-1)!=1||(!s.len&&L%3==0&&q!=3)))continue;search(extend(s,q),split);}}
int main(int argc,char**argv){if(argc<4)throw runtime_error("N kmin kmax");N=parse(argv[1]);int kl=stoi(argv[2]),kh=stoi(argv[3]);if(N>parse("10000000000000000000000")||kl<6||kh>19)throw runtime_error("unsupported bounds");
// Simple componentwise prime lower bounds, strengthened by the exact first-five
// compatibility minimum; excludes k with product greater than N.
V small[]={2,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71};V small2[]={2,3,5,7,11,13,17,19,23,29};V min5=UINT64_MAX;for(int mask=0;mask<1024;mask++)if(__builtin_popcount(mask)==5){U A=1,B=1;bool ok=true;for(int j=0;j<10;j++)if(mask>>j&1){if(!comp(A,B,small2[j]))ok=false;A*=small2[j];B*=2*small2[j]-1;}if(ok)min5=min(min5,V(A));}if(min5!=22610)throw runtime_error("min5");
array<U,20> amin{};amin[0]=1;for(int j=1;j<=19;j++)amin[j]=j==5?min5:amin[j-1]*small[j-1];while(kh>=kl&&amin[kh]>N)--kh;V cap=0;for(int k=kl;k<=kh;k++)for(int r=2;r<=k;r++){V x=root(N/amin[k-r],r); // strict universal D>=2 yields q^(r+1)<r*2^(k-2)*N
V y=root((U(r)<<(k-2))*N,r+1);cap=max(cap,min(x,y));}cap+=10000;if(cap>=UINT32_MAX)throw runtime_error("sieve capacity");cerr<<"N="<<dec(N)<<" k="<<kl<<".."<<kh<<" cap="<<cap<<endl;isp.assign(cap+1,true);isp[0]=isp[1]=false;for(V p=2;p<=cap/p;p++)if(isp[p])for(V q=p*p;q<=cap;q+=p)isp[q]=false;for(V p=2;p<=cap;p++)if(isp[p])primes.push_back(p);
for(int k=kl;k<=kh;k++){State s;s.k=s.r=k;s.H=(1ULL<<k)-1;st={};search(s,true);total[k].add(st);}cerr<<"shards="<<tasks.size()<<endl;sort(tasks.begin(),tasks.end(),[](auto&a,auto&b){return a.k>b.k;});auto start=chrono::steady_clock::now();size_t done=0;
#pragma omp parallel for schedule(dynamic,1)
for(size_t j=0;j<tasks.size();j++){st={};search(tasks[j],false);
#pragma omp critical
{total[tasks[j].k].add(st);++done;if(done%10000==0)cerr<<"done "<<done<<"/"<<tasks.size()<<endl;}}
for(int k=kl;k<=kh;k++){auto&s=total[k];cout<<"k="<<k<<" nodes="<<dec(s.nodes)<<" terminal="<<dec(s.terminal)<<" prime="<<dec(s.prime)<<" sum="<<dec(s.sum)<<" product="<<dec(s.product)<<" transform="<<dec(s.transform)<<" known="<<dec(s.known)<<" hits="<<dec(s.hits)<<endl;}cout<<"COMPLETE shards="<<done<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;}
