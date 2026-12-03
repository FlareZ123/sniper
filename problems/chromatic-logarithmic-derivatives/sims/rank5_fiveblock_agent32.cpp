// Agent32: exact fixed-total five-variable support certificates.
// No floating-point sign decisions.
#include <bits/stdc++.h>
using namespace std; using I=long long; using Z=__int128_t;
constexpr int Q=4096,T=256,K=32,LM=11,MAXM=55;constexpr I W=1LL<<40;
constexpr I NEG=-(1LL<<61);
struct Term{int u,k,c;};struct Core{int id,p;vector<int>S,code;vector<Term>terms;vector<vector<int>>aut;};
vector<Core> load(string fn){ifstream f(fn);int n;f>>n;vector<Core>cs(n);for(int i=0;i<n;++i){auto&c=cs[i];int nt,na;f>>c.id>>c.p>>nt>>na;c.S.resize(c.p);for(int&x:c.S)f>>x;c.code.resize(32);for(int&x:c.code)f>>x;c.terms.resize(nt);for(auto&t:c.terms)f>>t.u>>t.k>>t.c;c.aut.assign(na,vector<int>(c.p));for(auto&a:c.aut)for(int&x:a)f>>x;}return cs;}
struct J{I x=0,y=0,z=0;}; struct Tm{int m,e,c;};
struct Pot{I c=0,u[5][12]{},v[5][5][23]{};};
struct Range{array<int,5>lo,hi;};
struct Counts{I profiles=0,prior=0,covered=0,fail=0,interval=0,cheap=0,aff=0,match=0,exact=0,splitZ=0,splitX=0,leaf=0;};
I PW[Q+1][MAXM+1];int starts[51],endsZ[51];
I narrow(Z z){assert(z>=numeric_limits<I>::min()&&z<=numeric_limits<I>::max());return (I)z;}
int pc(int x){return __builtin_popcount((unsigned)x);}
int sum5(array<int,5> x){return accumulate(x.begin(),x.end(),0);}
// All endpoint costs are rounded at W; proof bound independent of lengths.
struct Worker{
 Core c;vector<int> pref,var;vector<vector<int>> ap;vector<Tm> terms;vector<int> pre;int M,S,norm;I err;
 array<J,K> jets[Q+1];array<bool,Q+1> ready{};
 Counts cnt;int minFirst,maxFirst,maxM;bool abort=false;ofstream fails;
 Worker(Core cc,vector<int> vars,int a,int b,int mm,string ff):c(move(cc)),var(move(vars)),minFirst(a),maxFirst(b),maxM(mm),fails(ff){
  assert(var.size()==5);for(int i=0;i<c.p;i++)if(find(var.begin(),var.end(),i)==var.end())pref.push_back(i);assert(pref.size()>=4);pre.resize(pref.size());
  for(auto A:c.aut){vector<int>p(pref.size());bool ok=true;for(int j=0;j<(int)pref.size();j++){auto it=find(pref.begin(),pref.end(),A[pref[j]]);if(it==pref.end()){ok=false;break;}p[j]=it-pref.begin();}if(ok)ap.push_back(p);}
  norm=0;for(auto t:c.terms)norm+=abs(t.c);assert(norm<=742);err=(I)norm*(55*800+3081)+32*3082;
 }
 bool canonical(int d){for(const auto&a:ap)for(int j=0;j<d;j++){if(a[j]>=d)break;if(pre[a[j]]<pre[j])return false;if(pre[a[j]]>pre[j])break;}return true;}
 void makeTerms(){terms.clear();ready.fill(false);for(auto t:c.terms){int m=0,e=-t.k;for(int j=0;j<(int)pref.size();j++)if(t.u>>pref[j]&1)e+=pre[j];for(int j=0;j<5;j++)if(t.u>>var[j]&1){m|=1<<j;e++;}assert(e>=0&&e<=55);terms.push_back({m,e,t.c});}}
 const array<J,K>& getJ(int p){if(!ready[p]){auto&jj=jets[p];jj.fill(J{});for(auto t:terms){I v=t.c*PW[p][t.e];jj[t.m].x+=v;jj[t.m].y+=v*t.e;jj[t.m].z+=v*t.e*t.e;}ready[p]=true;}return jets[p];}
 bool normalize(Range& R){if(sum5(R.lo)>S||sum5(R.hi)<S)return false;for(int i=0;i<5;i++){R.lo[i]=max(R.lo[i],S-(sum5(R.hi)-R.hi[i]));R.hi[i]=min(R.hi[i],S-(sum5(R.lo)-R.lo[i]));if(R.lo[i]>R.hi[i])return false;}return true;}
 array<int,5> center(const Range&R){auto x=R.lo;int left=S-sum5(x);while(left){int j=-1;for(int i=0;i<5;i++)if(x[i]<R.hi[i]&&(j<0||x[i]<x[j]))j=i;assert(j>=0);x[j]++;left--;}return x;}
 int pivot(int p,const Range&R){auto x=center(R);auto&j=getJ(p);long double r=0,d=0;int ss[K]={};for(int m=1;m<K;m++){int bit=__builtin_ctz(m);ss[m]=ss[m^(1<<bit)]+x[bit];}for(int m=0;m<K;m++){long double v=(long double)PW[p][ss[m]]/W;r+=v*j[m].x;d+=v*(j[m].y+ss[m]*(long double)j[m].x);}long double u=(r>0?d/r+5.L*p/(Q-p):0);if(!isfinite((double)u))u=0;return (int)llround(clamp(u,0.L,(long double)(M-5))*T);}
 Pot potential(int p,int a,int t,const Range& R){
  Z q=Q,z=p,dt=Q-p,aa=Q-a,tt=T,k=t;Z A=-dt*k+5*z*tt;Z den=q*q*tt*tt*aa*aa;
  I al=narrow(((5*q*q*tt*tt+A*A-dt*dt*tt*tt*M)*aa*aa-dt*dt*tt*tt*q*q)*W/den);
  I be=narrow((2*dt*tt*A+dt*dt*tt*tt)*aa*aa*W/den);
  I ga=narrow(dt*dt*tt*tt*aa*aa*W/den);
  auto& jj=getJ(p);I U[K],V[K],B[K];for(int m=0;m<K;m++){auto j=jj[m];U[m]=narrow(((Z)al*j.x+(Z)be*j.y+(Z)ga*j.z)/W);V[m]=narrow(((Z)be*j.x+2*(Z)ga*j.y)/W);B[m]=narrow((Z)ga*j.x/W);}
  auto F=[&](int m,int s)->I{assert(s>=0&&s<=55);return narrow(((Z)U[m]+(Z)V[m]*s+(Z)B[m]*s*s)*PW[p][s]/W);};
  Pot P;P.c=F(0,0)+F(31,S);
  for(int i=0;i<5;i++){int m=1<<i;for(int x=R.lo[i];x<=R.hi[i];x++)P.u[i][x]=F(m,x)+F(31^m,S-x);}
  for(int i=0;i<5;i++)for(int j=i+1;j<5;j++){int m=(1<<i)|(1<<j);int lo=max(R.lo[i]+R.lo[j],S-(sum5(R.hi)-R.hi[i]-R.hi[j])),hi=min(R.hi[i]+R.hi[j],S-(sum5(R.lo)-R.lo[i]-R.lo[j]));assert(lo<=hi);for(int x=lo;x<=hi;x++)P.v[i][j][x]=F(m,x)+F(31^m,S-x);}
  return P;
 }
 pair<int,int> qrange(const Range&R,int i,int j){return {max(R.lo[i]+R.lo[j],S-(sum5(R.hi)-R.hi[i]-R.hi[j])),min(R.hi[i]+R.hi[j],S-(sum5(R.lo)-R.lo[i]-R.lo[j]))};}
 I ubCheap(const Pot&P,const Range&R){I a=P.c;for(int i=0;i<5;i++)a+=*max_element(P.u[i]+R.lo[i],P.u[i]+R.hi[i]+1);for(int i=0;i<5;i++)for(int j=i+1;j<5;j++){auto[l,h]=qrange(R,i,j);a+=*max_element(P.v[i][j]+l,P.v[i][j]+h+1);}return a;}
 I ubMatching5(const Pot&P,const Range&R){I g[5][5][23];for(int i=0;i<5;i++)for(int j=i+1;j<5;j++){fill(g[i][j],g[i][j]+23,NEG);auto[l,h]=qrange(R,i,j);for(int x=R.lo[i];x<=R.hi[i];x++)for(int y=R.lo[j];y<=R.hi[j];y++)if(x+y>=l&&x+y<=h)g[i][j][x+y]=max(g[i][j][x+y],P.u[i][x]+P.u[j][y]);for(int q=l;q<=h;q++){assert(g[i][j][q]!=NEG);g[i][j][q]+=5*P.v[i][j][q];}}
  Z a=5*(Z)P.c;for(int k=0;k<5;k++){int i=(k+1)%5,j=(k+4)%5,l=(k+2)%5,m=(k+3)%5;if(i>j)swap(i,j);if(l>m)swap(l,m);auto[ql,qh]=qrange(R,i,j);auto[rl,rh]=qrange(R,l,m);I b=NEG;for(int q=ql;q<=qh;q++)for(int r=rl;r<=rh;r++){int s=S-q-r;if(s>=R.lo[k]&&s<=R.hi[k])b=max(b,g[i][j][q]+g[l][m][r]+P.u[k][s]);}assert(b!=NEG);a+=b;}return narrow(a);}
 pair<I,array<int,5>> exact(const Pot&P,const Range&R){I best=NEG;array<int,5>arg{};for(int a=R.lo[0];a<=R.hi[0];a++)for(int b=R.lo[1];b<=R.hi[1];b++){I f=P.c+P.u[0][a]+P.u[1][b]+P.v[0][1][a+b];for(int c=R.lo[2];c<=R.hi[2];c++){I g=f+P.u[2][c]+P.v[0][2][a+c]+P.v[1][2][b+c];int lo=max(R.lo[3],S-a-b-c-R.hi[4]),hi=min(R.hi[3],S-a-b-c-R.lo[4]);for(int d=lo;d<=hi;d++){int e=S-a-b-c-d;I h=g+P.u[3][d]+P.u[4][e]+P.v[0][3][a+d]+P.v[0][4][a+e]+P.v[1][3][b+d]+P.v[1][4][b+e]+P.v[2][3][c+d]+P.v[2][4][c+e]+P.v[3][4][d+e];if(h>best){best=h;arg={a,b,c,d,e};}}}}assert(best!=NEG);return {best,arg};}
 bool endpoint(int p,int a,int t,const Range&R,array<int,5>&arg){Pot P=potential(p,a,t,R);if(ubCheap(P,R)+err<0){cnt.cheap++;return true;}if(ubMatching5(P,R)+5*err<0){cnt.match++;return true;}auto [v,x]=exact(P,R);cnt.exact++;arg=x;return v+err<0;}
 // Check actual endpoint gap for a reference split, only to choose which axis to subdivide.
 long double screen(int p,const array<int,5>&x){auto&j=getJ(p);long double r=0,d=0,dd=0;int ss[K]={};for(int m=1;m<K;m++){int bit=__builtin_ctz(m);ss[m]=ss[m^(1<<bit)]+x[bit];}for(int m=0;m<K;m++){long double v=(long double)PW[p][ss[m]]/W;r+=v*j[m].x;d+=v*(j[m].y+ss[m]*(long double)j[m].x);dd+=v*(j[m].z+2*ss[m]*(long double)j[m].y+ss[m]*ss[m]*(long double)j[m].x);}if(r<=0)return 1e6;long double z=(long double)p/Q,mu=d/r+5*z/(1-z),va=dd/r-d*d/(r*r)+5*z/((1-z)*(1-z));return mu+va-(M-5);}
 bool verify(int a,int b,Range R,int depth=0){if(!normalize(R))return true;cnt.interval++;int p=(a+b)/2,t=pivot(p,R);array<int,5>arg=center(R);bool l=endpoint(a,a,t,R,arg),r=false;if(l)r=endpoint(b,a,t,R,arg);if(l&&r)return true;
   int k=-1;for(int i=0;i<5;i++)if(R.hi[i]>R.lo[i]&&(k<0||R.hi[i]-R.lo[i]>R.hi[k]-R.lo[k]))k=i;
   // If the worst split is safe pointwise but not on the full z-cell, first bisect z.
   // If a tangent remains loose from the shared pivot, subdivide the fiber.
   long double tau=(long double)Q*Q/((Q-a)*(long double)(Q-a));
   long double sv=screen(l?b:a,arg);bool zfirst=(b-a>1&&(k<0||b-a>64||sv>=tau-0.1L));
   if(zfirst){cnt.splitZ++;return verify(a,p,R,depth+1)&&verify(p,b,R,depth+1);}
   if(k>=0){cnt.splitX++;int m=(R.lo[k]+R.hi[k])/2;Range L=R,H=R;L.hi[k]=m;H.lo[k]=m+1;return verify(a,b,L,depth+1)&&verify(a,b,H,depth+1);}
   if(b-a>1){cnt.splitZ++;return verify(a,p,R,depth+1)&&verify(p,b,R,depth+1);}
   cnt.fail++;fails<<"FAIL M "<<M<<" S "<<S<<" a "<<a<<" b "<<b<<" prefix ";for(int v:pre)fails<<v<<' ';fails<<" split ";for(int v:arg)fails<<v<<' ';fails<<" pivot "<<t<<"\n";fails.flush();return false;
 }
 bool prior(const Range&R){int mi=*min_element(pre.begin(),pre.end()),ma=*max_element(pre.begin(),pre.end());for(int i=0;i<5;i++){mi=min(mi,R.lo[i]+1);ma=max(ma,R.hi[i]+1);}return ma<=5||mi>=5||ma-mi<=2;}
 void runPrefix(){for(int w:c.code)if(pc(w)==2){int sum=0;for(int j=0;j<(int)pref.size();j++)if(w>>pref[j]&1)sum+=pre[j];assert(none_of(var.begin(),var.end(),[&](int i){return (w>>i)&1;}));if(sum<3)return;}makeTerms();int P=accumulate(pre.begin(),pre.end(),0);for(S=0;S<=min(55,maxM-P-5);S++){M=P+S+5;Range R;R.lo.fill(0);R.hi.fill(11);if(!normalize(R))continue;cnt.profiles++;if(prior(R)){cnt.prior++;continue;}int a=starts[M-5],b=endsZ[M-5];if(a>=b){cnt.covered++;continue;}vector<int>cuts{a,b};for(int x:{2560,2816,3008,3136,3264,3392,3520,3648,3712})if(a<x&&x<b)cuts.push_back(x);sort(cuts.begin(),cuts.end());bool ok=true;for(int i=0;i+1<(int)cuts.size();i++)if(!verify(cuts[i],cuts[i+1],R)){ok=false;break;}if(ok)cnt.covered++;}}
 void rec(int d,int s){if(d==(int)pref.size()){runPrefix();return;}for(int l=(d?1:minFirst);l<=(d?12:maxFirst)&&s+l+(int)pref.size()-1-d+5<=maxM;l++){pre[d]=l;if(canonical(d+1))rec(d+1,s+l);}}
 void print(){cerr<<"core "<<c.id<<" first "<<minFirst<<' '<<maxFirst<<" maxM "<<maxM<<" aut "<<ap.size()<<" norm "<<norm<<" profiles "<<cnt.profiles<<" prior "<<cnt.prior<<" covered "<<cnt.covered<<" fail "<<cnt.fail<<" nodes "<<cnt.interval<<" cheap "<<cnt.cheap<<" affine "<<cnt.aff<<" matching "<<cnt.match<<" exact "<<cnt.exact<<" splitZ "<<cnt.splitZ<<" splitX "<<cnt.splitX<<"\n";}
};
int main(int argc,char**argv){if(argc!=9){cerr<<"usage: ./fiveblock cores.txt CORE FIRSTLO FIRSTHI MAXM five-indexes-csv bounds failfile\n";return 2;}auto cs=load(argv[1]);int core=stoi(argv[2]),a=stoi(argv[3]),b=stoi(argv[4]),mm=stoi(argv[5]);vector<int>var;stringstream v(argv[6]);string x;while(getline(v,x,','))var.push_back(stoi(x));ifstream ff(argv[7]);int d;while(ff>>d)ff>>starts[d]>>endsZ[d];for(int p=0;p<=Q;p++){PW[p][0]=W;for(int e=1;e<=55;e++)PW[p][e]=PW[p][e-1]*p/Q;}Worker w(cs.at(core),var,a,b,mm,argv[8]);w.rec(0,0);w.print();return w.cnt.fail?1:0;}
