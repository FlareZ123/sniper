// Conditional k=7 bounded Pillai census using published global quotient/prefix exclusions.
// g++ -O3 -march=native -fopenmp -std=c++17 pillai_bounded_lattice_agent59.cpp -o bounded
#include <bits/stdc++.h>
#include <omp.h>
using namespace std; using U=__uint128_t; using I=__int128_t; using V=uint64_t;
U N; V cap; vector<unsigned>P;vector<unsigned>pi; unsigned pmin=2,pmax=UINT32_MAX;int k;
thread_local int K; thread_local vector<unsigned>ps;
string str(U n){if(!n)return"0";string s;while(n){s+=char('0'+n%10);n/=10;}reverse(s.begin(),s.end());return s;}
U parse(const string&s){U n=0;for(char c:s){assert(c>='0'&&c<='9');U z;assert(!__builtin_mul_overflow(n,U(10),&z));assert(!__builtin_add_overflow(z,U(c-'0'),&n));}return n;}
U mul(U a,U b){U z;assert(!__builtin_mul_overflow(a,b,&z));return z;}
U pw(U x,int r){U y=1;while(r--)y=mul(y,x);return y;}
U cd(U a,U b){assert(b);return a/b+(a%b!=0);}
U gcd(U a,U b){if(a<=UINT64_MAX&&b<=UINT64_MAX)return std::gcd(V(a),V(b));while(b){U t=a%b;a=b;b=t;}return a;}
bool lepow(V x,int r,U n){if(!x)return true;U t=1;while(r--){if(x>n/t)return false;t*=x;}return true;}
V root(U n,int r){long double f=r==2?sqrtl((long double)n):powl((long double)n,1.L/r);V x=f>=UINT64_MAX?UINT64_MAX:V(f);while(x<UINT64_MAX&&lepow(x+1,r,n))++x;while(!lepow(x,r,n))--x;return x;}
V croot(U n,int r){V t=root(n,r);return t+(pw(t,r)<n);}
size_t li(V q){assert(q>=1);return q-1<pi.size()?pi[q-1]:lower_bound(P.begin(),P.end(),q)-P.begin();}
size_t ui(V q){return q<pi.size()?pi[q]:upper_bound(P.begin(),P.end(),q)-P.begin();}
bool prime(V x){return x<=cap&&binary_search(P.begin(),P.end(),x);}
U inv(U a,U b){if(b==1)return 0;a%=b;U m=b,n=a;I s=0,t=1;assert(b<(U(1)<<126));while(n){U q=m/n,r=m%n;I w=s-I(q)*t;s=t;t=w;m=n;n=r;}assert(m==1);return s<0?U(s+I(b)):U(s);}
U mm(U a,U b,U m){if(m==1)return 0;U z;if(!__builtin_mul_overflow(a,b,&z))return z%m;U r=0;a%=m;while(b){if(b&1)r=(r+a)%m;b>>=1;if(b)a=(2*a)%m;}return r;}
V smod(U a,V q){return a<=UINT64_MAX?V(a)%q:V(a%q);}
bool comp(U A,U B,V q){return smod(B,q)&&gcd(A,2*U(q)-1)==1;}
// All four restrictions are explicit proof dependencies, not conjectural heuristics.
bool allowed7(U c,const vector<unsigned>&s){
 auto matches=[&](initializer_list<unsigned> p){size_t i=0;for(unsigned q:p){if(i>=s.size())return true;if(s[i++]!=q)return false;}return true;};
 if(c==92)return matches({2,13,151});
 if(c==94)return matches({2,29,137});
 if(c==106)return matches({3});
 if(c==122)return s.empty()||s[0]==11||s[0]==13||s[0]==17;
 return false;
}
V wheel[48]; bool squares[5][257];const unsigned mods[5]={64,63,65,11,17};
struct Stats{array<V,18>nodes{};U caps=0,empty=0,ttries=0,qtries=0,xtries=0,known=0,pairs=0,tprog=0,qprog=0,sprog=0,stries=0,ftprog=0,fttries=0,modpass=0,terminal=0;V hits=0;void add(const Stats&s){for(int i=0;i<18;i++)nodes[i]+=s.nodes[i];caps+=s.caps;empty+=s.empty;ttries+=s.ttries;qtries+=s.qtries;xtries+=s.xtries;known+=s.known;pairs+=s.pairs;tprog+=s.tprog;qprog+=s.qprog;sprog+=s.sprog;stries+=s.stries;ftprog+=s.ftprog;fttries+=s.fttries;modpass+=s.modpass;terminal+=s.terminal;hits+=s.hits;}};
thread_local Stats st;
U envelope(U A,U B,U c,U M,U R,U qmax){U b=B*R,d=c*A*M;if(2*b<=d||M>~U(0)/(b-1))return qmax;U u=M*(b-1)/(2*b-d);if(u<qmax){st.caps++;return u;}return qmax;}
void found(U A,U B,U c,U x,U y){assert(y>x&&A*x*y<=N&&B*(2*x-1)*(2*y-1)+1==c*A*x*y);if(y%2==0||y%3==0||y%5==0||y%7==0||y%11==0)return;st.hits++;
#pragma omp critical(io)
{cout<<"CANDIDATE k="<<K<<" c="<<str(c)<<" n="<<str(A*x*y)<<" factors=";for(auto q:ps)cout<<q<<",";cout<<str(x)<<","<<str(y)<<endl;}}
// Given Q and half-sum t, cheap exact residue filters then exact square/binary reconstruction.
void pair_sum(U A,U B,U c,U Q,U t,V low,V high){st.pairs++;if(!(Q&1)||t<=low||t>Q||gcd(A,Q)!=1)return;V w=wheel[min<unsigned>(ps.back(),47)];if(w>1&&std::gcd(smod(Q,w),w)>1)return;
 for(int j=0;j<5;j++){unsigned m=mods[j],a=smod(t,m),b=smod(Q,m);if(!squares[j][(a*a+m-b)%m])return;}st.modpass++;
 if(t<=UINT64_MAX){U z=t*t;if(z<Q)return;z-=Q;V w=root(z,2);if(U(w)*w!=z)return;U x=t-w;if(x<low||x>high||!prime(V(x))||x*(t+w)!=Q)return;found(A,B,c,x,t+w);return;}
 U Z=2*t;V h=V(min<U>(high,(Z-1)/2));if(h<low)return;V l=low;auto le=[&](V x){return U(x)<=Q/(Z-x);};if(!le(l))return;while(l<h){V m=l+(h-l+1)/2;if(le(m))l=m;else h=m-1;}if(Q%l||Q/l!=Z-l||!prime(l))return;found(A,B,c,l,Q/l);
}
void pair_product(U A,U B,U c,U Q,V low,V high){if(Q%2==0||4*B<=c*A)return;U d=(4*B-c*A)/2,H=(B+1)/2,z=d*Q+H;if(z%(2*B))return;pair_sum(A,B,c,Q,z/(2*B),low,high);}
void known(U A,U B,U c,int r,U Q){st.known++;if(Q<=1||gcd(A,Q)!=1||(Q&1)==0)return;unsigned prev=ps.back();V w=wheel[min<unsigned>(prev,47)];if(w>1&&std::gcd(smod(Q,w),w)>1)return;if(r==2){V h=min(cap,root(Q,2));if(h>prev)pair_product(A,B,c,Q,V(prev)+1,h);return;}
 U n=c*A*Q-1;if(n%B||gcd(Q,n/B)!=1||B*pw(2,r)<=c*A)return;U D=B*pw(2,r)-c*A;U l=max<U>(V(prev)+1,(B<<(r-1))/D+1),h=min<U>(root(Q,r),(r*(B<<(r-1))-1)/D);if(l>h)return;assert(h<=cap);U T=n/B;if(prev>=3){if(T%3==2||Q%3==0)return;if(T%3==1&&Q%3!=1)return;if(T%9==3||T%9==6){if(Q%3!=2)return;}}for(size_t i=li(V(l)),e=ui(V(h));i<e;i++){unsigned q=P[i];if(smod(Q,q))continue;if(comp(A,B,q)&&gcd(c,2*U(q)-1)==1&&T%(2*U(q)-1)==0){ps.push_back(q);known(A*q,B*(2*U(q)-1),c,r-1,Q/q);ps.pop_back();}break;}}
U pmod(U A,U B){return (A&1)?2*B:4*B;}
U qres(U A,U B,U c){U v=inv(c*A,B);if(!(v&1))v+=B;if(!(A&1)){U t=((1+8-B%8)%8)/2,z=((c*A+8-2*(B%8))%8)/2;assert(z&1);U q4=t*z%4;if(v%4!=q4)v+=2*B;assert(v%4==q4);}return v;}
U first(U v,U m,U lo){return v>=lo?v:v+cd(lo-v,m)*m;}
U tmod(U A){return A&1?4*A:2*A;}
U tres(U A,U B){U v=A-inv(B,A);while(v%4!=1)v+=A;return v;}
// Finite product and half-sum interval derived at the exact ordered endpoints.
void terminal(U A,U B,U c,V low,V high,U qlo,U qhi){st.terminal++;if(low>high||qlo>qhi)return;U D=4*B-c*A,d=D/2,H=(B+1)/2;
 auto valid=[&](V x){U z=D*x-2*B;return z>0 && z*x<2*B*x-B-1;};assert(D*low>2*B);
 if(!valid(low))return;if(!valid(high)){V l=low,h=high;while(l<h){V m=l+(h-l+1)/2;if(valid(m))l=m;else h=m-1;}high=l;}
 auto rat=[&](V x){return pair<U,U>{2*B*x-B-1,D*x-2*B};};
 auto le=[&](V x){auto[n,z]=rat(x);return U(x)*n<=qhi*z;}; // guarded size domain in proof
 if(!le(high))return;if(!le(low)){V l=low,h=high;while(l<h){V m=l+(h-l)/2;if(le(m))h=m;else l=m+1;}low=l;}
 size_t ia=li(low),ib=ui(high);if(ia>=ib)return;low=P[ia];high=P[ib-1];auto[nl,dl]=rat(low);auto[nh,dh]=rat(high);
 U ql=max(qlo,cd(U(high)*nh,dh)),qh=min(qhi,U(low)*nl/dl);if(ql>qh)return;
 U tl=cd(U(high)*dh+nh,2*dh),th=(U(low)*dl+nl)/(2*dl);if(tl>th)return;
 // Product congruence and the independently parameterized half-sum congruence.
 U qm=pmod(A,B),qr=qres(A,B,c),q0=first(qr,qm,ql);U tm=d,tr=0;if((H+d)%2)return;
 if(A&1)tr=mm((H+d)/2,inv(B,d),d);else{tm=2*d;U q4=qr%4;tr=mm((H+d*q4)/2,inv(B,tm),tm);}
 U t0=first(tr,tm,tl),qcount=q0>qh?0:(qh-q0)/qm+1,tcount=t0>th?0:(th-t0)/tm+1,xcount=ib-ia;
 if(!qcount||!tcount)return;
 if(xcount<=qcount&&xcount<=tcount){for(size_t i=ia;i<ib;i++){U x=P[i];st.xtries++;U z=D*x-2*B,n=2*B*x-B-1;if(n%z)continue;U y=n/z;if(y<=x||x*y>qh||x*y<ql)continue;found(A,B,c,x,y);}return;}
 if(qcount<=tcount){st.qprog++;for(U q=q0;q<=qh;q+=qm){st.qtries++;pair_product(A,B,c,q,low,high);}return;}
 st.sprog++;for(U t=t0;t<=th;t+=tm){st.stries++;U z=2*B*t;if(z<H)continue;assert((z-H)%d==0);U Q=(z-H)/d;if(Q<ql||Q>qh)continue;assert(Q%qm==qr%qm);pair_sum(A,B,c,Q,t,low,high);}
}
V lowref(U A,U B,U c,int r,V l,V h,U qmin,U qmax){for(int i=0;i<3;i++){if(l>h)return 0;U z=qmax/l;V t=root(z,r-1);if(pw(t,r-1)<z||qmax%l)t++;U R=pw(2*U(t)-1,r-1),Z=pw(t,r-1),bR=B*R;U u=2*bR+cd(Z,qmin),v=c*A*Z;if(u<=v)return 0;U n=cd(bR,u-v);if(n<=l)return l;if(n>h)return 0;l=V(n);}return l;}
struct Task{U A,B,L,H,Qmax;int r,k;size_t lo;vector<unsigned>ps;};vector<Task>tasks;bool collecting=false;
// Exact equal-coordinate ratio lower product bound, including the reciprocal term.
U lower_product(U A,U B,U c,int r,U Qmin,U qmax){V l=1,h=root(qmax,r);auto ok=[&](V q){return B*pw(2*U(q)-1,r)+1<=c*A*pw(q,r);};if(!ok(l))return Qmin;if(ok(h))return max(Qmin,pw(h,r)+1);while(l+1<h){V m=l+(h-l)/2;if(ok(m))l=m;else h=m;}return max(Qmin,pw(l,r)+1);}
void dfs(U A,U B,int r,size_t lo,U inL,U inH,U qmax){
 if(collecting&&ps.size()==4){tasks.push_back({A,B,inL,inH,qmax,r,K,lo,ps});return;}st.nodes[r]++;qmax=min(qmax,N/A);if(lo>=P.size()||!qmax)return;V cp=root(qmax,r);if(P[lo]>cp)return;
 U Q=1,R=1,M=1,R0=1;V minima[17];int got=0;size_t fi=P.size();for(size_t i=lo;i<P.size()&&got<r;i++){V q=P[i];if(!comp(A,B,q))continue;if(!got)fi=i;if(Q>qmax/q)return;if(got==r-1){M=Q;R0=R;}Q*=q;R*=2*U(q)-1;minima[got++]=q;}assert(got==r);
 U minN=A*Q;V step=ps.empty()||ps[0]==2?2:8,res=step==2?0:2;
 U L=max(inL,B*R/minN+1),H=min(inH,(B*(U(1)<<r)-1)/A);V t=croot(qmax,r);
 U fixedM=1,fixedR=1;int free=r;V fill=t;while(free>1&&minima[free-1]>fill){V z=minima[--free];fixedM*=z;fixedR*=2*U(z)-1;fill=croot(cd(qmax,fixedM),free);}
 U num=B*fixedR*pw(2*U(fill)-1,free),den=A*fixedM*pw(fill,free),hh=num/den,rem=num%den;if(minN<=den/(den-rem))hh++;H=min(H,hh);
 L+=(res+step-L%step)%step;if(H<res)return;H-=(H+step-res)%step;if(L>H)return;
 auto cok=[&](U c){return allowed7(c,ps)&&gcd(c,B)==1&&(c%3!=0||ps.empty()||ps[0]==3);};while(L<=H&&!cok(L))L+=step;while(L<=H&&!cok(H))H-=step;if(L>H)return;
 qmax=envelope(A,B,H,M,R0,qmax);if(qmax<Q){st.empty++;return;}cp=root(qmax,r);t=croot(qmax,r);
 if(A>1){U tl=max(R,cd(L*A*Q-1,B)),th=min(pw(2*U(t)-1,r),(H*A*qmax-1)/B);if(tl>th)return;U count=(th-tl)/tmod(A)+1;
 if(count<=16&&(H-L)/step<=128){st.tprog++;for(U T=first(tres(A,B),tmod(A),tl);T<=th;T+=tmod(A)){st.ttries++;if(ps.back()>=3&&T%3==2)continue;assert((B*T+1)%A==0);U W=(B*T+1)/A,l=max(L,cd(W,qmax)),h=min(H,W/Q);l+=(res+step-l%step)%step;for(U c=l;c<=h;c+=step){if(W%c||!cok(c))continue;st.qtries++;known(A,B,c,r,W/c);}}return;}}
 auto ok=[&](V q,U c){U Q0=1,T0=1,lhs,rhs;bool ov=false;for(int i=0;i<r;i++){V z=q+2*i-(q==2&&i>0);U u,v;if(__builtin_mul_overflow(Q0,U(z),&u)||__builtin_mul_overflow(T0,2*U(z)-1,&v)){ov=true;break;}Q0=u;T0=v;}if(ov||__builtin_mul_overflow(B,T0,&lhs)||__builtin_mul_overflow(c*A,Q0,&rhs))return B*pw(2*U(q)-1,r)<c*A*pw(q,r);return lhs<rhs;};
 auto top=[&](V l,V h,U c){if(l>h||!ok(l,c))return V(0);if(ok(h,c))return h;while(l+1<h){V m=l+(h-l)/2;if(ok(m,c))l=m;else h=m;}return l;};
 V m=P[fi];
 if(A>1&&(r==2||(H-L)/step<=3)){bool all=true;vector<array<U,7>>plan;for(U c=L;c<=H;c+=step){if(!cok(c))continue;U D=(B<<r)-c*A;U l=max<U>(m,(B<<(r-1))/D+1),h=min<U>(cp,(r*(B<<(r-1))-1)/D);if(l>h)continue;V hi=top(V(l),V(h),c);if(!hi)continue;U qhi=envelope(A,B,c,M,R0,qmax),qlo=max(Q,pw(hi,r)+1);if(qlo>qhi)continue;
 if(r==2){plan.push_back({c,qlo,qhi,l,hi,0,0});continue;}
 // Stronger fixed-quotient transform modulus lcm(cA,4).
 qlo=lower_product(A,B,c,r,qlo,qhi);if(qlo>qhi)continue;U tl=max(R,cd(c*A*qlo-1,B)),th=(c*A*qhi-1)/B;if(tl>th)continue;U cb=c*A,tm=cb/gcd(cb,U(4))*4,tr=cb-inv(B,cb);while(tr%4!=1)tr+=cb;tr%=tm;U t0=first(tr,tm,tl),ct=t0>th?0:(th-t0)/tm+1;
 U qm=pmod(A,B),q0=first(qres(A,B,c),qm,qlo),cq=q0>qhi?0:(qhi-q0)/qm+1;if(!ct||!cq)continue;if(min(ct,cq)>32){all=false;break;}if(ct<cq)plan.push_back({c,qlo,qhi,l,hi,t0,th});else plan.push_back({c,qlo,qhi,l,hi,0,0});}
 if(all){for(auto p:plan){U c=p[0],ql=p[1],qh=p[2];V l=V(p[3]),h=V(p[4]);if(r==2){terminal(A,B,c,l,h,ql,qh);continue;}if(p[5]){st.ftprog++;U tm=c*A/gcd(c*A,U(4))*4;for(U T=p[5];T<=p[6];T+=tm){st.fttries++;U z=B*T+1;assert(z%(c*A)==0);known(A,B,c,r,z/(c*A));}}else{st.qprog++;U qm=pmod(A,B);for(U q=first(qres(A,B,c),qm,ql);q<=qh;q+=qm){st.qtries++;known(A,B,c,r,q);}}}return;}}
 U D=(B<<r)-H*A,DL=(B<<r)-L*A;V l=V(max<U>(m,(B<<(r-1))/DL+1));V h=V(min<U>(cp,(r*(B<<(r-1))-1)/D));h=top(l,h,H);if(!h)return;assert(h<=cap);size_t a=li(l),b=ui(h);if(r>=3&&b-a>=4){l=lowref(A,B,L,r,l,h,Q,qmax);if(!l)return;a=li(l);}assert(r>=3);
 for(size_t i=a;i<b;i++){unsigned q=P[i];if(ps.empty()&&(q<pmin||q>pmax))continue;if(!comp(A,B,q))continue;if(L==H&&gcd(L,2*U(q)-1)!=1)continue;if(ps.empty()&&L==H&&L%3==0&&q!=3)continue;ps.push_back(q);bool any=false;for(U cc:{U(92),U(94),U(106),U(122)})if(L<=cc&&cc<=H&&allowed7(cc,ps)&&gcd(cc,B*(2*U(q)-1))==1){any=true;break;}if(any)dfs(A*q,B*(2*U(q)-1),r-1,i+1,L,H,qmax/q);ps.pop_back();}
}
void sieve(V n){V sq=root(n,2);vector<bool>b(sq+1,true);vector<unsigned>small;b[0]=b[1]=false;for(V i=2;i<=sq;i++)if(b[i]){small.push_back(i);if(i<=sq/i)for(V j=i*i;j<=sq;j+=i)b[j]=false;}P.push_back(2);const V block=1<<21;vector<unsigned char> mark(block);for(V start=3;start<=n;start+=2*block){V len=min(block,(n-start)/2+1),end=start+2*(len-1);fill(mark.begin(),mark.begin()+len,0);for(V p:small){if(p==2)continue;if(p*p>end)break;V z=max(p*p,((start+p-1)/p)*p);if(!(z&1))z+=p;for(V j=z;j<=end;j+=2*p)mark[(j-start)/2]=1;}for(V i=0;i<len;i++)if(!mark[i])P.push_back(start+2*i);}pi.resize(min<V>(n+1,10000001));size_t j=0;for(size_t i=1;i<pi.size();i++){while(j<P.size()&&P[j]<=i)j++;pi[i]=j;}}
int main(int argc,char**argv){assert(argc>=4&&argc<=8);N=parse(argv[1]);int lo=atoi(argv[2]),hi=atoi(argv[3]);unsigned shard=argc>=5?atoi(argv[4]):0;if(argc>=6)pmin=atoi(argv[5]);if(argc>=7)pmax=atoi(argv[6]);unsigned shards=argc>=8?atoi(argv[7]):100;assert(shards>0&&shard<=shards&&lo==7&&hi==7);assert(pmin>=2&&pmax>=pmin&&N>=100000000000000000ULL&&N<=parse("8193613126657808805087106")&&lo>=7&&hi<=12&&lo<=hi);
 const char*m[]={"1","2","10","70","1190","22610","700910","28737310","1622901770","95751204430","6798335514530","537068505647870","52095645047843390"};array<U,13> amin{};for(int i=0;i<=12;i++)amin[i]=parse(m[i]);cap=0;for(int kk=lo;kk<=hi;kk++)for(int r=2;r<=kk;r++)cap=max(cap,min(root(N/amin[kk-r],r),root(U(r)*(U(1)<<(kk-2))*N,r+1)));cap+=10000;cerr<<"sieve "<<cap<<endl;assert(cap<UINT32_MAX);sieve(cap);cerr<<"primes "<<P.size()<<endl;
 wheel[0]=1;for(unsigned i=1;i<48;i++){bool p=i>=2;for(unsigned j=2;j*j<=i;j++)if(i%j==0)p=false;wheel[i]=wheel[i-1]*(p&&i<=43?i:1);}for(int i=0;i<5;i++)for(unsigned j=0;j<mods[i];j++)squares[i][j*j%mods[i]]=true;
 array<Stats,18>totals;auto start=chrono::steady_clock::now();collecting=true;for(K=lo;K<=hi;K++){st={};ps.clear();const unsigned LB[]={0,0,0,0,0,0,0,0,160,310,598,1178,2336};dfs(1,1,K,0,LB[K],(U(1)<<K)-1,N);totals[K].add(st);}collecting=false;cerr<<"tasks "<<tasks.size()<<endl;sort(tasks.begin(),tasks.end(),[](const Task&a,const Task&b){if(a.k!=b.k)return a.k>b.k;if(a.ps[0]!=b.ps[0])return a.ps[0]>b.ps[0];return a.ps<b.ps;});V done=0;map<pair<int,unsigned>,V>todo;map<pair<int,unsigned>,Stats>part;for(size_t i=0;i<tasks.size();i++){if(shard&&i%shards!=shard-1)continue;auto&t=tasks[i];todo[{t.k,t.ps[0]}]++;}for(auto [key,v]:todo)cerr<<"GROUP k="<<key.first<<" p="<<key.second<<" tasks="<<v<<endl;
#pragma omp parallel for schedule(dynamic,1)
 for(size_t i=0;i<tasks.size();i++){if(shard&&i%shards!=shard-1)continue;auto&t=tasks[i];K=t.k;ps=t.ps;st={};dfs(t.A,t.B,t.r,t.lo,t.L,t.H,t.Qmax);
#pragma omp critical(agg)
 {totals[K].add(st);auto key=make_pair(K,ps[0]);part[key].add(st);if(--todo[key]==0)cout<<"GROUP DONE k="<<key.first<<" p="<<key.second<<" hits="<<part[key].hits<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;done++;if(done%1000==0)cerr<<"progress "<<done<<"/"<<tasks.size()<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;}}
 for(K=lo;K<=hi;K++){auto&s=totals[K];cout<<"k="<<K<<" nodes=";for(int r=K;r>=2;r--)cout<<s.nodes[r]<<",";cout<<" caps="<<str(s.caps)<<" empty="<<str(s.empty)<<" transform="<<str(s.tprog)<<" ttries="<<str(s.ttries)<<" fixed-transform="<<str(s.ftprog)<<" fttries="<<str(s.fttries)<<" product="<<str(s.qprog)<<" qtries="<<str(s.qtries)<<" halfsum="<<str(s.sprog)<<" stries="<<str(s.stries)<<" known="<<str(s.known)<<" pairs="<<str(s.pairs)<<" modpass="<<str(s.modpass)<<" terminal="<<str(s.terminal)<<" xtries="<<str(s.xtries)<<" hits="<<s.hits<<endl;}cout<<"DONE tasks="<<done<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
}
