// Exact bounded Pillai census, with extremal suffix-product cap.
// g++ -O3 -march=native -fopenmp -std=c++17 frontier.cpp -o frontier
#include <bits/stdc++.h>
#include <omp.h>
using namespace std; using U=__uint128_t; using I=__int128_t; using V=uint64_t;
U N; vector<unsigned>P;vector<bool>isp;vector<unsigned>pi; V sc; int mode=1; unsigned pmin=2,pmax=UINT32_MAX;
string str(U x){if(!x)return"0";string s;while(x){s+=char('0'+x%10);x/=10;}reverse(s.begin(),s.end());return s;}
U parse(const string&s){U x=0;for(char c:s){assert(c>='0'&&c<='9');x=x*10+(c-'0');}return x;}
U pw(U x,int r){U y=1;while(r--){U v;bool overflow=__builtin_mul_overflow(y,x,&v);assert(!overflow);y=v;}return y;}
U cd(U a,U b){return a/b+(a%b!=0);}
U gcd(U a,U b){if(a<=UINT64_MAX&&b<=UINT64_MAX)return std::gcd(V(a),V(b));while(b){U t=a%b;a=b;b=t;}return a;}
bool lepow(V x,int r,U n){if(!x)return true;U t=1;while(r--){U v;if(__builtin_mul_overflow(t,U(x),&v)||v>n)return false;t=v;}return true;}
V root(U n,int r){long double f=r==2?sqrtl((long double)n):pow((double)n,1.0/r);V x=f>=UINT64_MAX?UINT64_MAX:V(f);while(x<UINT64_MAX&&lepow(x+1,r,n))++x;while(!lepow(x,r,n))--x;return x;}
V croot(U n,int r){V t=root(n,r);return t+(pw(t,r)<n);}
size_t li(V q){assert(q>=1);return q-1<pi.size()?pi[q-1]:lower_bound(P.begin(),P.end(),q)-P.begin();}
size_t ui(V q){return q<pi.size()?pi[q]:upper_bound(P.begin(),P.end(),q)-P.begin();}
U inv(U a,U b){a%=b;if(!a)return 0;I s=0,t=1;U m=b,n=a;while(n){U q=m/n,r=m%n;I w=s-I(q)*t;s=t;t=w;m=n;n=r;}if(m!=1)return 0;return s<0?U(s+I(b)):U(s);}
V smod(U a,V q){return a<=UINT64_MAX?V(a)%q:V(a%q);}
bool compat(U A,U B,V q){return smod(B,q)&&gcd(A,2*U(q)-1)==1;}
// Prime product of primes <=43 fits in uint64_t.
V wheel[48];
struct Stats{array<V,18>nodes{};U ct=0,empty=0,ttries=0,qtries=0,xtries=0,known=0,pairs=0,tprog=0,qprog=0;V hits=0;void add(const Stats&s){for(int i=0;i<18;i++)nodes[i]+=s.nodes[i];ct+=s.ct;empty+=s.empty;ttries+=s.ttries;qtries+=s.qtries;xtries+=s.xtries;known+=s.known;pairs+=s.pairs;tprog+=s.tprog;qprog+=s.qprog;hits+=s.hits;}};
thread_local Stats st;thread_local vector<unsigned>ps;thread_local int k;
U envelope(U A,U B,U c,U M,U R,U qmax){if(!mode)return qmax;U b=B*R,d=c*A*M;if(2*b<=d||M>~U(0)/(b-1))return qmax;U u=M*(b-1)/(2*b-d);if(u<qmax){st.ct++;return u;}return qmax;}
void found(U A,U B,U c,U x,U y){assert(y>x&&A*x*y<=N&&B*(2*x-1)*(2*y-1)+1==c*A*x*y);if(y%2==0||y%3==0||y%5==0||y%7==0||y%11==0)return;st.hits++;
#pragma omp critical(io)
{cout<<"CANDIDATE k="<<k<<" c="<<str(c)<<" n="<<str(A*x*y)<<" factors=";for(auto q:ps)cout<<q<<",";cout<<str(x)<<","<<str(y)<<endl;}}
void pair_product(U A,U B,U c,U Q,V low,V high){st.pairs++;if(Q%2==0||4*B<=c*A)return;U d=(4*B-c*A)/2, C=(B+1)/2,z=d*Q+C;if(z%B)return;U S=z/B;if(S%2||S<2*U(low)+1||S>Q+1)return;V h=V(min<U>(high,(S-1)/2));if(h<low)return;
 if(S<=UINT64_MAX){U D=S*S;if(D<4*Q)return;D-=4*Q;V q=root(D,2);if(U(q)*q!=D||(S-q)%2)return;U x=(S-q)/2;if(x<low||x>h||x>sc||!isp[V(x)]||x*(S-x)!=Q)return;found(A,B,c,x,S-x);return;}
 V l=low;auto le=[&](V x){return U(x)<=Q/(S-x);};if(!le(l))return;while(l<h){V m=l+(h-l+1)/2;if(le(m))l=m;else h=m-1;}if(Q%l||Q/l!=S-l||l>sc||!isp[l])return;found(A,B,c,l,Q/l);
}
void known(U A,U B,U c,int r,U Q){st.known++;if(Q<=1||gcd(A,Q)!=1||(Q&1)==0)return;unsigned prev=ps.back();V w=wheel[min<unsigned>(prev,47)];if(w>1&&std::gcd(smod(Q,w),w)>1)return;if(r==2){V h=min(sc,root(Q,2));if(h>prev)pair_product(A,B,c,Q,V(prev)+1,h);return;}
 U n=c*A*Q-1;if(n%B||gcd(Q,n/B)!=1||B*pw(2,r)<=c*A)return;U D=B*pw(2,r)-c*A;U l=max<U>(V(prev)+1,(B<<(r-1))/D+1),h=min<U>(root(Q,r),(r*(B<<(r-1))-1)/D);if(l>h)return;assert(h<=sc);U T=n/B;if(prev>=3){if(T%3==2||Q%3==0)return;if(T%3==1&&Q%3!=1)return;if(T%9==3||T%9==6){if(Q%3!=2)return;}}for(size_t i=li(V(l)),e=ui(V(h));i<e;i++){unsigned q=P[i];if(smod(Q,q))continue;if(compat(A,B,q)&&gcd(c,2*U(q)-1)==1&&T%(2*U(q)-1)==0){ps.push_back(q);known(A*q,B*(2*U(q)-1),c,r-1,Q/q);ps.pop_back();}break;}}
U pmod(U A,U B){return (A&1)?2*B:4*B;}
U firstQ(U A,U B,U c,U lo){U v=inv(c*A,B);if(!v)return 0;if(!(v&1))v+=B;if(!(A&1)){U t=((1+8-B%8)%8)/2,z=((c*A+8-2*(B%8))%8)/2;assert(z&1);U q4=t*z%4;if(v%4!=q4)v+=2*B;assert(v%4==q4);}return v>=lo?v:v+cd(lo-v,pmod(A,B))*pmod(A,B);}
U tmod(U A){return A&1?4*A:2*A;}
U firstT(U A,U B,U lo){U v=inv(B,A);assert(v);v=A-v;while(v%4!=1)v+=A;return v>=lo?v:v+cd(lo-v,tmod(A))*tmod(A);}
V lowref(U A,U B,U c,int r,V l,V h,U qmin,U qmax){for(int i=0;i<3;i++){if(l>h)return 0;U z=qmax/l;V t=root(z,r-1);if(pw(t,r-1)<z||qmax%l)t++;U R=pw(2*U(t)-1,r-1),Z=pw(t,r-1),bR=B*R;U u=2*bR+cd(Z,qmin),v=c*A*Z;if(u<=v)return 0;U n=cd(bR,u-v);if(n<=l)return l;if(n>h)return 0;l=V(n);}return l;}
struct Task{U A,B,L,H,Qmax;int r,k;size_t lo;vector<unsigned>ps;};vector<Task>tasks;bool collecting=false;
void dfs(U A,U B,int r,size_t lo,U inL,U inH,U qmax){
 if(collecting&&ps.size()==3){tasks.push_back({A,B,inL,inH,qmax,r,k,lo,ps});return;}st.nodes[r]++;qmax=min(qmax,N/A);if(lo>=P.size()||!qmax)return;V cap=root(qmax,r);if(P[lo]>cap)return;
 U Q=1,R=1,M=1,R0=1;V minima[17];int got=0;size_t first=P.size();for(size_t i=lo;i<P.size()&&got<r;i++){V q=P[i];if(!compat(A,B,q))continue;if(!got)first=i;if(Q>qmax/q)return;if(got==r-1){M=Q;R0=R;}Q*=q;R*=2*U(q)-1;minima[got++]=q;}assert(got==r);
 U minN=A*Q;V step=ps.empty()||ps[0]==2?2:8,res=step==2?0:2;
 U L=max(inL,B*R/minN+1),H=min(inH,(B*(U(1)<<r)-1)/A);V t=croot(qmax,r);// Water-fill the log-concave transform ratio under coordinate minima.
 U fixedM=1,fixedR=1;int free=r;V fill=t;
 while(free>1&&minima[free-1]>fill){V z=minima[--free];fixedM*=z;fixedR*=2*U(z)-1;fill=croot(cd(qmax,fixedM),free);}
 U num=B*fixedR*pw(2*U(fill)-1,free),den=A*fixedM*pw(fill,free),hh=num/den,rem=num%den;if(minN<=den/(den-rem))hh++;H=min(H,hh);
 L+=(res+step-L%step)%step;if(H<res)return;H-=(H+step-res)%step;if(L>H)return;
 auto cok=[&](U c){return gcd(c,B)==1&&(c%3!=0||ps.empty()||ps[0]==3);};while(L<=H&&!cok(L))L+=step;while(L<=H&&!cok(H))H-=step;if(L>H)return;
 qmax=envelope(A,B,H,M,R0,qmax);if(qmax<Q){st.empty++;return;}cap=root(qmax,r);t=croot(qmax,r);
 // Transform progression independent of fixed quotient; cap costs.
 if(A>1){U tl=max(R,cd(L*A*Q-1,B)),th=min(pw(2*U(t)-1,r),(H*A*qmax-1)/B);if(tl>th)return;U count=(th-tl)/tmod(A)+1;
 if(count<=16&&(H-L)/step<=128){st.tprog++;for(U T=firstT(A,B,tl);T<=th;T+=tmod(A)){st.ttries++;if(ps.back()>=3&&T%3==2)continue;assert((B*T+1)%A==0);U W=(B*T+1)/A,l=max(L,cd(W,qmax)),h=min(H,W/Q);l+=(res+step-l%step)%step;for(U c=l;c<=h;c+=step){if(W%c||!cok(c))continue;st.qtries++;known(A,B,c,r,W/c);}}return;}}
 auto ok=[&](V q,U c){
 // Distinct primes: q_i>=q+2i for odd smallest prime, with one even exception.
 U Q0=1,T0=1,lhs,rhs;bool ov=false;for(int i=0;i<r;i++){V z=q+2*i-(q==2&&i>0);U u,v;if(__builtin_mul_overflow(Q0,U(z),&u)||__builtin_mul_overflow(T0,2*U(z)-1,&v)){ov=true;break;}Q0=u;T0=v;}
 if(ov||__builtin_mul_overflow(B,T0,&lhs)||__builtin_mul_overflow(c*A,Q0,&rhs))return B*pw(2*U(q)-1,r)<c*A*pw(q,r);
 return lhs<rhs;
 };
 auto top=[&](V l,V h,U c){if(l>h||!ok(l,c))return V(0);if(ok(h,c))return h;while(l+1<h){V m=l+(h-l)/2;if(ok(m,c))l=m;else h=m;}return l;};
 V m=P[first];
 // For few quotients try whole suffix products, or direct last two primes.
 if(A>1&&(r==2||(H-L)/step<=3)){bool all=true;vector<array<U,5>> plan;for(U c=L;c<=H;c+=step){if(!cok(c))continue;U D=(B<<r)-c*A;U l=max<U>(m,(B<<(r-1))/D+1),h=min<U>(cap,(r*(B<<(r-1))-1)/D);if(l>h)continue;V hi=top(V(l),V(h),c);if(!hi)continue;U qhi=envelope(A,B,c,M,R0,qmax),qlo=max(Q,pw(hi,r)+1);if(qlo>qhi)continue;U count=(qhi-qlo)/pmod(A,B)+1;
 if(r!=2&&count>32){all=false;break;}plan.push_back({c,qlo,qhi,l,hi});}
 if(all){for(auto p:plan){U c=p[0],ql=p[1],qh=p[2];V l=V(p[3]),h=V(p[4]);U count=(qh-ql)/pmod(A,B)+1;if(r!=2||count<=max<U>(8,(ui(h)-li(l))/3)){st.qprog++;U v=firstQ(A,B,c,ql);if(!v)continue;for(;v<=qh;v+=pmod(A,B)){st.qtries++;known(A,B,c,r,v);}}
 else{U D=4*B-c*A;assert(h<=sc);for(size_t i=li(l),e=ui(h);i<e;i++){U x=P[i];st.xtries++;U den=D*x-2*B,num=2*B*x-B-1;if(num%den)continue;U y=num/den;if(y<=x||x*y>qh)continue;found(A,B,c,x,y);}}}return;}}
 // Branch by the next prime; lower and upper quotient endpoints.
 U D=(B<<r)-H*A,DL=(B<<r)-L*A;V l=V(max<U>(m,(B<<(r-1))/DL+1));V h=V(min<U>(cap,(r*(B<<(r-1))-1)/D));h=top(l,h,H);if(!h)return;assert(h<=sc);size_t a=li(l),b=ui(h);if(r>=3&&b-a>=4){l=lowref(A,B,L,r,l,h,Q,qmax);if(!l)return;a=li(l);}assert(r>=3);
 for(size_t i=a;i<b;i++){unsigned q=P[i];if(ps.empty()&&(q<pmin||q>pmax))continue;if(!compat(A,B,q))continue;if(L==H&&gcd(L,2*U(q)-1)!=1)continue;if(ps.empty()&&L==H&&L%3==0&&q!=3)continue;ps.push_back(q);dfs(A*q,B*(2*U(q)-1),r-1,i+1,L,H,qmax/q);ps.pop_back();}
}
int main(int argc,char**argv){assert(argc>=4&&argc<=8);N=parse(argv[1]);int lo=atoi(argv[2]),hi=atoi(argv[3]);if(argc>=5)mode=atoi(argv[4]);unsigned shard=argc>=6?atoi(argv[5]):0;if(argc>=7)pmin=atoi(argv[6]);if(argc>=8)pmax=atoi(argv[7]);assert(pmin>=2&&pmax>=pmin);assert(N>=100000000000000000ULL&&N<=parse("8193613126657808805087106")&&lo>=7&&hi<=16&&lo<=hi);
 const char* m[]={"1","2","10","70","1190","22610","700910","28737310","1622901770","95751204430","6798335514530","537068505647870","52095645047843390","5261660149832182390","668230839028687163530","66329305564170367801654","7495211528751251561586902"};array<U,17> amin{};for(int i=0;i<=16;i++)amin[i]=parse(m[i]);V cap=0;for(int kk=lo;kk<=hi;kk++)for(int r=2;r<=kk;r++)cap=max(cap,min(root(N/amin[kk-r],r),root(U(r)*(U(1)<<(kk-2))*N,r+1)));cap+=10000;sc=cap;cerr<<"sieve "<<cap<<endl;assert(cap<UINT32_MAX);
 wheel[0]=1;for(unsigned i=1;i<48;i++){bool prime=i>=2;for(unsigned j=2;j*j<=i;j++)if(i%j==0)prime=false;wheel[i]=wheel[i-1]*(prime&&i<=43?i:1);}
 isp.assign(cap+1,true);isp[0]=isp[1]=false;for(V i=2;i<=cap/i;i++)if(isp[i])for(V j=i*i;j<=cap;j+=i)isp[j]=false;for(V i=2;i<=cap;i++)if(isp[i])P.push_back(unsigned(i));pi.resize(min<V>(cap+1,10000001));for(size_t i=1;i<pi.size();i++)pi[i]=pi[i-1]+isp[i];array<Stats,18> totals;auto start=chrono::steady_clock::now();collecting=true;for(k=lo;k<=hi;k++){st={};ps.clear();const unsigned LB[]={0,0,0,0,0,0,0,0,160,310,598,1178,2336,4630,9200,18252,36202};dfs(1,1,k,0,LB[k],(U(1)<<k)-1,N);totals[k].add(st);}collecting=false;cerr<<"tasks "<<tasks.size()<<endl;sort(tasks.begin(),tasks.end(),[](const Task&a,const Task&b){if(a.k!=b.k)return a.k>b.k;if(a.ps[0]!=b.ps[0])return a.ps[0]>b.ps[0];return a.ps<b.ps;});V done=0;map<pair<int,unsigned>,V> todo;map<pair<int,unsigned>,Stats> part;for(size_t i=0;i<tasks.size();i++){if(shard&&i%100!=shard-1)continue;auto&t=tasks[i];todo[{t.k,t.ps[0]}]++;}for(auto [key,v]:todo)cerr<<"GROUP k="<<key.first<<" p="<<key.second<<" tasks="<<v<<endl;
#pragma omp parallel for schedule(dynamic,1)
 for(size_t i=0;i<tasks.size();i++){if(shard&&i%100!=shard-1)continue;auto&t=tasks[i];k=t.k;ps=t.ps;st={};dfs(t.A,t.B,t.r,t.lo,t.L,t.H,t.Qmax);
#pragma omp critical(agg)
 {totals[k].add(st);auto key=make_pair(k,ps[0]);part[key].add(st);if(--todo[key]==0)cout<<"GROUP DONE k="<<key.first<<" p="<<key.second<<" hits="<<part[key].hits<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;done++;if(done%1000==0)cerr<<"progress "<<done<<"/"<<tasks.size()<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;}}
 for(k=lo;k<=hi;k++){auto&s=totals[k];cout<<"k="<<k<<" nodes=";for(int r=k;r>=2;r--)cout<<s.nodes[r]<<",";cout<<" caps="<<str(s.ct)<<" empty="<<str(s.empty)<<" transform="<<str(s.tprog)<<" ttries="<<str(s.ttries)<<" product="<<str(s.qprog)<<" qtries="<<str(s.qtries)<<" known="<<str(s.known)<<" pairs="<<str(s.pairs)<<" xtries="<<str(s.xtries)<<" hits="<<s.hits<<endl;}cout<<"DONE tasks="<<done<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
}
