#include <bits/stdc++.h>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;using U=uint64_t;using W=__uint128_t;using Z=boost::multiprecision::uint256_t;
constexpr U S=1ULL<<56;
U ceildiv(W a,W b){assert(b);W q=(a+b-1)/b;assert(q<=numeric_limits<U>::max());return U(q);}
U mul(U a,U b){return ceildiv(W(a)*b,S);}
U powup(U a,U b){U q=S;while(b){if(b&1)q=mul(q,a);b>>=1;if(b)a=mul(a,a);}return q;}
struct Stats{U n,N,S1;W S2;};
Stats stats(const vector<U>&p,int rep){U n=1,phi=1,p1=1;W p2=1;for(int i=0;i<(int)p.size();i++){U q=p[i];if(i==rep){n*=q*q;phi*=q*(q-1);p1*=3*q*q-2*q;p2*=W(q)*q*q*q+W(q)*q*q-q;}else{n*=q;phi*=q-1;p1*=2*q-1;p2*=W(q)*q+q-1;}}U c=rep<0?0:p[rep]-1;W s2=p2-W(n)*n-2*W(p1)+3*W(n)-1;if(c)s2-=W(c)*(2*(n/p[rep])-3);return {n,n-phi-1,p1-2*n+1-c,s2};}
bool early(const Stats&s,U J){if(J<=1)return true;U N=s.N,T=s.S1;W N2=W(N)*N;if(W(J-1)*(2*N+4*T)<=N2&&W(2)*T*(W(J)*J-1)<W(N)*(N+1))return true;if(W(J)*(2*N+4*T)>N2)return false;W q=(W(2)*J*T+N-1)/N;if(q+J>=N)return false;U L=N-J-U(q);Z l=L,j=J;return j*j*Z(s.S2)*l+j*j*j*Z(T)*T<l*l*l*l;}
struct Branch{U flip,req;uint32_t parent;uint8_t bit;};
struct Topo{
 vector<int>E;int w,rep,piv;vector<vector<int>>H,O;vector<array<U,2>>f0,f1;vector<U>lower;vector<Branch>branches;int rmax;
 bool compat(const vector<int>&a,const vector<int>&b)const{for(int i=0;i<w;i++)if(a[i]+b[i]<E[i])return true;return false;}
 bool le(const vector<int>&a,const vector<int>&b)const{for(int i=0;i<w;i++)if(a[i]>b[i])return false;return true;}
 Topo(int ww,int rr):E(ww,1),w(ww),rep(rr){if(rep>=0)E[rep]=2;piv=w-1;if(rep==piv)piv--;vector<int>a(w);function<void(int)>gen=[&](int i){if(i==w){if(accumulate(a.begin(),a.end(),0)==0)return;H.push_back(a);auto b=a;for(int j=0;j<w;j++)b[j]=E[j]-a[j];O.push_back(b);return;}int hi=i==piv?0:E[i];for(a[i]=0;a[i]<=hi;a[i]++)gen(i+1);a[i]=0;};gen(0);int N=H.size();assert(N<=63);f0.resize(N);f1.resize(N);lower.resize(N);for(int i=0;i<N;i++){for(int k=0;k<i;k++)if(le(H[k],H[i]))lower[i]|=1ULL<<k;for(int b=0;b<2;b++){auto&v=b?O[i]:H[i];for(int j=i+1;j<N;j++){if(!compat(v,H[j]))f0[i][b]|=1ULL<<j;if(!compat(v,O[j]))f1[i][b]|=1ULL<<j;}}}vector<U>hist(N+1);function<void(int,U,U,U,U)> rec=[&](int i,U f,U req,U F0,U F1){if(i==N){hist[__builtin_popcountll(req)]++;branches.push_back({f,req,0,0});return;}U bit=1ULL<<i;for(int b=0;b<2;b++){if((b?F1:F0)&bit)continue;auto&v=b?O[i]:H[i];if(!compat(v,v))continue;U a0=F0|f0[i][b],a1=F1|f1[i][b];if(a0&a1)continue;rec(i+1,f|(b?bit:0),req|(b&&!(f&lower[i])?bit:0),a0,a1);}};rec(0,0,0,0,0);
 vector<U>expected=rep<0?vector<U>{1,63,1050,9030,41545,118629,233821,329205,327915,224280,100716,29337,5950,910,105,7}:vector<U>{1,46,510,2660,7005,10898,11025,7305,3115,860,126,5};while(hist.back()==0)hist.pop_back();assert(hist==expected);rmax=hist.size()-1;
 sort(branches.begin(),branches.end(),[](auto a,auto b){return a.flip<b.flip;});for(size_t i=1;i<branches.size();i++){auto&b=branches[i];b.bit=__builtin_ctzll(b.req);U prev=b.flip^(1ULL<<b.bit);auto it=lower_bound(branches.begin(),branches.begin()+i,prev,[](const Branch&x,U f){return x.flip<f;});assert(it!=branches.begin()+i&&it->flip==prev);b.parent=it-branches.begin();}
 }
 U weight(const vector<int>&a,const vector<U>&p)const{U q=1;for(int i=0;i<w;i++){int e=E[i]-a[i];if(e)q*=p[i]-1;if(e==2)q*=p[i];}return q;}
};
struct Tuple{
 const Topo&t;vector<U>a,b,z;U D=0,base=0,c;
 Tuple(const Topo&tt,const vector<U>&p):t(tt),c(t.rep<0?0:p[t.rep]-1){for(size_t j=0;j<t.H.size();j++){a.push_back(t.weight(t.H[j],p));b.push_back(t.weight(t.O[j],p));base+=a.back();D+=max(a.back(),b.back());}}
 void deficits(){if(!z.empty())return;z.resize(t.branches.size());z[0]=D-base;U minz=z[0];for(size_t j=1;j<z.size();j++){auto v=t.branches[j];z[j]=z[v.parent]+a[v.bit]-b[v.bit];assert(z[j]<=D);minz=min(minz,z[j]);}assert(minz==0);}
 U generic(U lo)const{return ceildiv(W(t.rmax)*(t.rmax-1)*S,2*(lo+1-t.rmax));}
 U clique()const{return ceildiv(W(c)*S,D);}
 bool highcheap()const{U lo=D/2;return 4*(ceildiv(W(t.branches.size()-1)*S,lo+1)+generic(lo)+clique())<=3*S;}
};
struct Powers{
 U D,lo,step,base;vector<U>p;
 Powers(U DD,U ll,bool high):D(DD),lo(ll){step=high?1:max(U(1),D/16384);base=ceildiv(W(D-lo-1)*S,D-2);U lim=high?128:D/step;for(U i=0;i<=lim;i++){p.push_back(powup(base,i*step));if(p.back()<=1)break;}}
 U operator()(U z)const{return p[min<U>(p.size()-1,z/step)];}
};
// Compute sum of normalized first and singleton-pair curvature bounds over an entire k interval.
// All intermediate products are upward-rounded with common scale S.
bool interval(Tuple&v,U lo,U hi,bool high,int&stage,U&accepted){assert(lo>=6&&lo<=hi&&hi<v.D);v.deficits();U D=v.D;Powers pw(D,lo,high);U rmax=v.t.rmax;vector<U>marked(v.b.size());for(size_t i=0;i<marked.size();i++)marked[i]=mul(ceildiv(W(v.b[i])*S,D),powup(pw.base,v.b[i]));
 W first=0,second=0;U far=0;U maxpair=rmax*(rmax-1)/2;bool usepairs=!high; // high half never needs singleton-pair refinement in normal runs
 for(size_t j=0;j<v.z.size();j++){U z=v.z[j],P=pw(z);if(P<=8){far++;continue;}U d=D-z;U mask=v.t.branches[j].req;U f=S,pc0=S,pc1=0,pc2=0;U b1=0,b2=0;
  if(!high){for(U m=mask;m;m&=m-1){U b=v.b[__builtin_ctzll(m)];if(b>=b1){b2=b1;b1=b;}else if(b>b2)b2=b;}U dp=d-b1-b2;for(U m=mask;m;m&=m-1){int i=__builtin_ctzll(m);U b=v.b[i];U cap=d?min(S,ceildiv(W(hi-1)*b*S,d)):S;f=mul(f,cap);U cp=dp?min(S,ceildiv(W(hi-1)*b*S,dp)):S;U vv=marked[i];pc2=mul(pc2,cp)+mul(pc1,vv);pc1=mul(pc1,cp)+mul(pc0,vv);pc0=mul(pc0,cp);}}
  if(z>=2){U q=ceildiv(W(z)*(z-1)*S,W(2)*D*D);first+=mul(mul(P,q),f);}if(usepairs)second+=mul(P,pc2);
 }
 // For every omitted tiny term P<=8/S, z(z-1)/(2D^2)<=1/2 and each pair product<=1.
 first+=W(far)*4;second+=W(far)*8*maxpair;
 auto val=[&](W scaled){Z num=Z(scaled)*hi*D*(D-2)*(D-2);Z den=Z(D-1)*(D-lo-1)*(D-lo-1);return (num+den-1)/den;};
 Z a=val(first)+v.generic(lo)+v.clique();auto pass=[&](Z x){return high?4*x<=3*Z(S):21*x<=10*Z(S);};if(pass(a)){stage=0;accepted=U(a);return true;}if(usepairs){Z b=val(first+second)+v.clique();if(pass(b)){stage=1;accepted=U(b);return true;}accepted=U(min(b,Z(numeric_limits<U>::max())));}else accepted=U(min(a,Z(numeric_limits<U>::max())));return false;
}
// Entropy moment bound for low residual intervals [lo,K-1].
bool lowentropy(const Tuple&v,U lo,U K){U D=v.D,A=v.t.rep<0?257:170;if(7*D<=8*K||lo<6)return false;Z den=Z(lo)*(D-K)*(7*D-8*K);Z num=Z(4)*A*D*D*S;Z near=(num+den-1)/den;Z far=Z(v.t.branches.size())*lo*powup(ceildiv(W(9)*S,10),lo-1);Z L=near+far+v.generic(lo)+v.clique();return 21*L<=10*Z(S);}
// All high indices: bound ordinary orientation deficit mass relative to top orientations M.
bool highproduct(const Tuple&v){U D=v.D,lo=D/2;U amin=numeric_limits<U>::max();for(size_t i=0;i<v.a.size();i++)amin=min(amin,max(v.a[i],v.b[i]));if(D<100||amin<20)return false;U rho=ceildiv(W(3)*S,5);Z p0=S,p1=0,p2=0;auto m=[](Z a,Z b){return (a*b+S-1)/S;};for(size_t i=0;i<v.a.size();i++){U d=max(v.a[i],v.b[i])-min(v.a[i],v.b[i]);if(!d)continue;d=min<U>(d,128);Z q0=S+powup(rho,d),q1=Z(d)*powup(rho,d-1),q2=d<2?Z(0):Z(d)*(d-1)*powup(rho,d-2);Z r2=m(p2,q0)+2*m(p1,q1)+m(p0,q2),r1=m(p1,q0)+m(p0,q1);p0=m(p0,q0);p1=r1;p2=r2;}Z L=(100*p2+198*D-1)/(198*D)+v.generic(lo)+v.clique();return 4*L<=3*Z(S);}
struct Count{U total=0,early=0,highcheap=0,highfull=0,highprod=0,low=0,lowent=0,fail=0,intervals=0,split=0,stage0=0,stage1=0,minJ=1000000,maxL=0;};
bool lowcheck(Tuple&v,U lo,U hi,Count&ct){if(lo>hi)return true;int stage=-1;U val=0;ct.intervals++;if(interval(v,lo,hi,false,stage,val)){if(stage==0)ct.stage0++;else ct.stage1++;ct.maxL=max(ct.maxL,val);return true;}if(lo==hi){cerr<<"LOWFAIL k="<<lo<<" D="<<v.D<<" bound="<<val<<endl;return false;}ct.split++;U m=lo+(hi-lo)/2;return lowcheck(v,lo,m,ct)&&lowcheck(v,m+1,hi,ct);}
int main(int argc,char**argv){int only=argc>1?atoi(argv[1]):-1,onlyrep=argc>2?atoi(argv[2]):-1;U begin=argc>3?strtoull(argv[3],nullptr,10):0,end=argc>4?strtoull(argv[4],nullptr,10):numeric_limits<U>::max();for(int type=0;type<2;type++){if(only>=0&&only!=type)continue;U K=type?1000:600,C=8*K*K;int w=type?7:6;U lim=type?(2*C/(3*5*7*11*13)+1):(C/(3*5*7*11)+1);vector<U>P;vector<bool>s(lim+1,true);s[0]=s[1]=false;for(U i=2;i<=lim;i++)if(s[i]){P.push_back(i);if(i*i<=lim)for(U j=i*i;j<=lim;j+=i)s[j]=false;}
 for(int rr=0;rr<(type?1:w);rr++){if(onlyrep>=0&&rr!=onlyrep)continue;int rep=type?-1:rr;Topo t(w,rep);Count ct;U ordinal=0;vector<U>p(w);function<void(int,int,U,U)> dfs=[&](int i,int st,U prod,U bound){if(i==w){U qidx=ordinal++;if(qidx<begin||qidx>=end)return;ct.total++;auto s=stats(p,rep);U J=K-1;if(early(s,J))ct.early++;else{U lo=1,hi=J;while(lo+1<hi){U mid=(lo+hi)/2;if(early(s,mid))lo=mid;else hi=mid;}J=lo;ct.minJ=min(ct.minJ,J);}Tuple v(t,p);bool ok=true;if(v.highcheap())ct.highcheap++;else if(highproduct(v))ct.highprod++;else{int stage;U val;if(interval(v,v.D/2,v.D-1,true,stage,val))ct.highfull++;else{cerr<<"HIGHFAIL D="<<v.D<<" val="<<val<<endl;ok=false;}}if(J<K-1){ct.low++;if(lowentropy(v,J+1,K))ct.lowent++;else ok=lowcheck(v,J+1,K-1,ct)&&ok;}if(!ok){ct.fail++;cerr<<"FAIL type="<<type<<" rep="<<rr<<" n="<<s.n<<" J="<<J<<" primes=";for(U q:p)cerr<<q<<',';cerr<<endl;}return;}
 for(int j=st;j<(int)P.size();j++){U q=P[j];W next=W(prod)*q;if(i==rep)next*=q;U b=i==0?C*q*q:bound;int rem=w-i-1+(rep>i);W mp=next;for(int z=0;z<rem&&mp<b;z++)mp*=q;if(mp>=b){if(i==0){if(W(q)*q*q*q*q>=C)break;continue;}break;}p[i]=q;dfs(i+1,j+1,U(next),b);}};dfs(0,0,1,0);cout<<type<<' '<<rr<<" total="<<ct.total<<" early="<<ct.early<<" highcheap="<<ct.highcheap<<" highprod="<<ct.highprod<<" highfull="<<ct.highfull<<" low="<<ct.low<<" lowent="<<ct.lowent<<" fail="<<ct.fail<<" intervals="<<ct.intervals<<" split="<<ct.split<<" stages="<<ct.stage0<<','<<ct.stage1<<" minJ="<<ct.minJ<<" maxL="<<ct.maxL<<" ordinal="<<ordinal<<" begin="<<begin<<" end="<<end<<endl;}
}}
