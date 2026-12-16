// Agent32: arbitrary fixed-total block, conditional support and marked maxima.
#include <bits/stdc++.h>
using namespace std;using I=long long;using Z=__int128_t;
#ifndef BS
#define BS 6
#endif
constexpr int B=BS,K=1<<B,ALL=K-1,Q=4096,T=256,MAXM=55;constexpr I W=1LL<<40;
using Vec=array<int,B>;
struct Term{int u,k,c;};struct Core{int id,p;vector<int>S,code;vector<Term>terms;vector<vector<int>>aut;};
vector<Core> load(string fn){ifstream f(fn);int n;f>>n;vector<Core>cs(n);for(auto&c:cs){int nt,na;f>>c.id>>c.p>>nt>>na;c.S.resize(c.p);for(int&x:c.S)f>>x;c.code.resize(32);for(int&x:c.code)f>>x;c.terms.resize(nt);for(auto&t:c.terms)f>>t.u>>t.k>>t.c;c.aut.assign(na,vector<int>(c.p));for(auto&a:c.aut)for(int&x:a)f>>x;}return cs;}
struct J{I x=0,y=0,z=0;};struct Tm{int m,e,c;};struct Range{Vec lo,hi;};
struct Pot{int m,lo,hi;I f[56]{};Z slope=0,inter=0;};
struct Counts{I profiles=0,prior=0,covered=0,fail=0,interval=0,cheap=0,aff=0,slack=0,dominated=0,splitZ=0,splitX=0,leaf=0;};
I PW[Q+1][56];int starts[51][9],endsZ[51][9];
I narrow(Z z){assert(z>=numeric_limits<I>::min()&&z<=numeric_limits<I>::max());return (I)z;}
int pc(int x){return __builtin_popcount((unsigned)x);}int sm(const Vec&x){return accumulate(x.begin(),x.end(),0);}
void sums(const Vec&x,int*s){s[0]=0;for(int m=1;m<K;m++){int bit=__builtin_ctz(m);s[m]=s[m^(1<<bit)]+x[bit];}}
struct Worker{
 Core c;vector<int>pref,var,pre,reps;vector<vector<int>>ap,markAut;vector<pair<int,int>> caps;int mark;vector<Tm>terms;int M,S,norm;I err;
 vector<array<J,K>>jets;array<bool,Q+1>ready{};Counts cnt;int minFirst,maxFirst,maxM;ofstream fails;
 Worker(Core cc,vector<int>vars,int a,int b,int mm,string ff,int mk):c(move(cc)),var(move(vars)),mark(mk),jets(Q+1),minFirst(a),maxFirst(b),maxM(mm),fails(ff){
  assert(var.size()==B);for(int i=0;i<c.p;i++)if(find(var.begin(),var.end(),i)==var.end())pref.push_back(i);assert(!pref.empty());if(mark>=0){auto it=find(pref.begin(),pref.end(),mark);assert(it!=pref.end());iter_swap(pref.begin(),it);}pre.resize(pref.size());
  for(auto A:c.aut){if(mark>=0&&A[mark]!=mark)continue;markAut.push_back(A);vector<int>p(pref.size());bool ok=true;for(int j=0;j<(int)pref.size();j++){auto it=find(pref.begin(),pref.end(),A[pref[j]]);if(it==pref.end()){ok=false;break;}p[j]=it-pref.begin();}if(ok)ap.push_back(p);}
  for(int m=0;m<K;m++){int n=ALL^m;if(pc(m)<pc(n)||(pc(m)==pc(n)&&m<n))reps.push_back(m);}assert(reps.size()==K/2);
  norm=0;for(auto t:c.terms)norm+=abs(t.c);assert(norm<=742);err=(I)norm*(55*800+3081)+K*3082;
 }
 bool canonical(int d){for(const auto&a:ap)for(int j=0;j<d;j++){if(a[j]>=d)break;if(pre[a[j]]<pre[j])return false;if(pre[a[j]]>pre[j])break;}return true;}
 void makeTerms(){terms.clear();ready.fill(false);for(auto t:c.terms){int m=0,e=-t.k;for(int j=0;j<(int)pref.size();j++)if(t.u>>pref[j]&1)e+=pre[j];for(int j=0;j<B;j++)if(t.u>>var[j]&1){m|=1<<j;e++;}assert(e>=0&&e<=55);terms.push_back({m,e,t.c});}}
 const array<J,K>&getJ(int p){if(!ready[p]){auto&jj=jets[p];jj.fill(J{});for(auto t:terms){I v=t.c*PW[p][t.e];jj[t.m].x+=v;jj[t.m].y+=v*t.e;jj[t.m].z+=v*t.e*t.e;}ready[p]=true;}return jets[p];}
 bool normalize(Range&R){
  for(;;){if(sm(R.lo)>S||sm(R.hi)<S)return false;bool changed=false;
   for(int i=0;i<B;i++){int l=max(R.lo[i],S-sm(R.hi)+R.hi[i]),h=min(R.hi[i],S-sm(R.lo)+R.lo[i]);if(l>h)return false;changed|=(l!=R.lo[i]||h!=R.hi[i]);R.lo[i]=l;R.hi[i]=h;}
   for(auto [m,cap]:caps){int lo=0,hi=0;for(int j=0;j<B;j++)if(m>>j&1)lo+=R.lo[j];else hi+=R.hi[j];if(lo>cap||S-hi>cap)return false;for(int j=0;j<B;j++){if(m>>j&1){int h=min(R.hi[j],cap-lo+R.lo[j]);if(h<R.lo[j])return false;changed|=(h!=R.hi[j]);R.hi[j]=h;}else{int l=max(R.lo[j],S-cap-hi+R.hi[j]);if(l>R.hi[j])return false;changed|=(l!=R.lo[j]);R.lo[j]=l;}}}
   if(!changed)return true;
  }
 }
 void makeCaps(int P){caps.clear();if(mark<0)return;int idx[16];fill(idx,idx+16,-1);for(int i=0;i<(int)pref.size();i++)idx[pref[i]]=i;for(auto&A:markAut){int m=0,cost=0;for(int j:pref){int i=A[j];if(idx[i]>=0)cost+=pre[idx[i]];else{auto it=find(var.begin(),var.end(),i);assert(it!=var.end());m|=1<<(it-var.begin());cost++;}}if(m){int cap=P-cost;bool found=false;for(auto&v:caps)if(v.first==m){v.second=min(v.second,cap);found=true;break;}if(!found)caps.push_back({m,cap});}else assert(cost==P);}}
 Vec center(const Range&R){auto x=R.lo;int left=S-sm(x);while(left){int j=-1;for(int i=0;i<B;i++)if(x[i]<R.hi[i]&&(j<0||x[i]<x[j]))j=i;assert(j>=0);x[j]++;left--;}return x;}
 pair<long double,long double> moments(int p,const Vec&x){auto&j=getJ(p);long double r=0,d=0,dd=0;int ss[K];sums(x,ss);for(int m=0;m<K;m++){long double v=(long double)PW[p][ss[m]]/W;r+=v*j[m].x;d+=v*(j[m].y+ss[m]*(long double)j[m].x);dd+=v*(j[m].z+2*ss[m]*(long double)j[m].y+ss[m]*ss[m]*(long double)j[m].x);}if(r<=0)return {0,1e6};long double z=(long double)p/Q,mu=d/r+5*z/(1-z),va=dd/r-d*d/(r*r)+5*z/((1-z)*(1-z));return {mu,mu+va-(M-5)};}
 int pivot(int p,const Range&R){long double u=moments(p,center(R)).first;if(!isfinite((double)u))u=0;return (int)llround(clamp(u,0.L,(long double)(M-5))*T);}
 void potentials(int p,int a,int t,const Range&R,array<Pot,K/2>&P){
  Z q=Q,z=p,dt=Q-p,aa=Q-a,tt=T,k=t,A=-dt*k+5*z*tt,den=q*q*tt*tt*aa*aa;
  I al=narrow(((5*q*q*tt*tt+A*A-dt*dt*tt*tt*M)*aa*aa-dt*dt*tt*tt*q*q)*W/den),be=narrow((2*dt*tt*A+dt*dt*tt*tt)*aa*aa*W/den),ga=narrow(dt*dt*tt*tt*aa*aa*W/den);
  auto&jj=getJ(p);I U[K],V[K],C[K];for(int m=0;m<K;m++){auto j=jj[m];U[m]=narrow(((Z)al*j.x+(Z)be*j.y+(Z)ga*j.z)/W);V[m]=narrow(((Z)be*j.x+2*(Z)ga*j.y)/W);C[m]=narrow((Z)ga*j.x/W);}
  auto F=[&](int m,int s){assert(s>=0&&s<=55);return narrow(((Z)U[m]+(Z)V[m]*s+(Z)C[m]*s*s)*PW[p][s]/W);};int lo[K],hi[K];sums(R.lo,lo);sums(R.hi,hi);
  for(int i=0;i<K/2;i++){int m=reps[i],n=ALL^m;auto&v=P[i];v.m=m;v.lo=max(lo[m],S-hi[n]);v.hi=min(hi[m],S-lo[n]);assert(v.lo<=v.hi);for(int s=v.lo;s<=v.hi;s++)v.f[s]=F(m,s)+F(n,S-s);}
 }
 int hull(const Z*f,int lo,int hi,int*H){int n=0;for(int x=lo;x<=hi;x++){while(n>=2){int a=H[n-2],b=H[n-1];if((f[b]-f[a])*(x-b)>(f[x]-f[b])*(b-a))break;n--;}H[n++]=x;}return n;}
 I value(const array<Pot,K/2>&P,const Vec&x){int ss[K];sums(x,ss);I v=0;for(auto&p:P)v+=p.f[ss[p.m]];return v;}
 // Every potential is majorized by an integer affine function; the remaining
 // slack is nonnegative. The shared fixed sum removes all unary slopes.
 bool affinePass(array<Pot,K/2>&P,const Range&R){
  Z c=P[0].f[0],lin[B]{},U[B][12]{};int H[56],ss[K],ui[B];auto x0=center(R);sums(x0,ss);
  for(int i=1;i<K/2;i++){auto&p=P[i];if(pc(p.m)==1){ui[__builtin_ctz(p.m)]=i;continue;}Z f[56];for(int q=p.lo;q<=p.hi;q++)f[q]=p.f[q];int n=hull(f,p.lo,p.hi,H);Z slope=0;if(n>1){int k=1;while(k+1<n&&H[k]<ss[p.m])k++;slope=(f[H[k]]-f[H[k-1]])/(H[k]-H[k-1]);}p.slope=slope;p.inter=f[p.lo]-slope*p.lo;for(int q=p.lo+1;q<=p.hi;q++)p.inter=max(p.inter,f[q]-slope*q);c+=p.inter;for(int j=0;j<B;j++)if(p.m>>j&1)lin[j]+=slope;}
  struct Seg{Z dy;int dx;};Seg seg[B*11];int ns=0,left=S;for(int i=0;i<B;i++){auto&p=P[ui[i]];for(int x=R.lo[i];x<=R.hi[i];x++)U[i][x]=(Z)p.f[x]+lin[i]*x;int n=hull(U[i],R.lo[i],R.hi[i],H);left-=R.lo[i];for(int j=1;j<n;j++)seg[ns++]={U[i][H[j]]-U[i][H[j-1]],H[j]-H[j-1]};}
  sort(seg,seg+ns,[](auto a,auto b){return a.dy*b.dx>b.dy*a.dx;});Z lam=0;if(ns){int k=0;while(k+1<ns&&left>seg[k].dx){left-=seg[k].dx;k++;}lam=seg[k].dy/seg[k].dx;}c+=lam*S;
  for(int i=0;i<B;i++){auto&p=P[ui[i]];p.slope=lam-lin[i];p.inter=(Z)p.f[p.lo]-p.slope*p.lo;for(int x=p.lo+1;x<=p.hi;x++)p.inter=max(p.inter,(Z)p.f[x]-p.slope*x);c+=p.inter;}
  if(c+err<0){cnt.aff++;return true;}return false;
 }
 struct P5{I c=0,u[5][12]{},v[5][5][23]{};};
 struct R5{array<int,5>lo,hi;int s;};
 int sum5(const array<int,5>&x){return accumulate(x.begin(),x.end(),0);}
 pair<int,int> qr5(const R5&R,int i,int j){return {max(R.lo[i]+R.lo[j],R.s-sum5(R.hi)+R.hi[i]+R.hi[j]),min(R.hi[i]+R.hi[j],R.s-sum5(R.lo)+R.lo[i]+R.lo[j])};}
 bool pass5(const P5&P,const R5&R,array<int,5>&arg){
  I ub=P.c;for(int i=0;i<5;i++)ub+=*max_element(P.u[i]+R.lo[i],P.u[i]+R.hi[i]+1);for(int i=0;i<5;i++)for(int j=i+1;j<5;j++){auto[l,h]=qr5(R,i,j);ub+=*max_element(P.v[i][j]+l,P.v[i][j]+h+1);}if(ub+err<0)return true;
  // Remove pair slopes using secants at the central feasible pair sum; any slopes work.
  Z lc=P.c,lin[5]{};int H[56];
  for(int i=0;i<5;i++)for(int j=i+1;j<5;j++){auto[l,h]=qr5(R,i,j);Z f[56];for(int q=l;q<=h;q++)f[q]=P.v[i][j][q];int n=hull(f,l,h,H);Z slope=0;if(n>1){int k=1;while(k+1<n&&2*H[k]<l+h)k++;slope=(f[H[k]]-f[H[k-1]])/(H[k]-H[k-1]);}Z inter=f[l]-slope*l;for(int q=l+1;q<=h;q++)inter=max(inter,f[q]-slope*q);lc+=inter;lin[i]+=slope;lin[j]+=slope;}
  // Use one common Lagrange multiplier for the fixed sum.
  struct Seg{Z dy;int dx;};Seg seg[55];int ns=0,left=R.s;Z U[5][12];for(int i=0;i<5;i++){for(int x=R.lo[i];x<=R.hi[i];x++)U[i][x]=(Z)P.u[i][x]+lin[i]*x;int n=hull(U[i],R.lo[i],R.hi[i],H);left-=R.lo[i];for(int j=1;j<n;j++)seg[ns++]={U[i][H[j]]-U[i][H[j-1]],H[j]-H[j-1]};}
  sort(seg,seg+ns,[](auto a,auto b){return a.dy*b.dx>b.dy*a.dx;});Z lam=0;if(ns){int k=0;while(k+1<ns&&left>seg[k].dx){left-=seg[k].dx;k++;}lam=seg[k].dy/seg[k].dx;}lc+=lam*R.s;for(int i=0;i<5;i++){Z inter=U[i][R.lo[i]]-lam*R.lo[i];for(int x=R.lo[i]+1;x<=R.hi[i];x++)inter=max(inter,U[i][x]-lam*x);lc+=inter;}if(lc+err<0)return true;
  // Conditional separability of the last triple, with the first two fixed.
  for(int a=R.lo[0];a<=R.hi[0];a++)for(int b=R.lo[1];b<=R.hi[1];b++){
   int s=R.s-a-b;if(s<R.lo[2]+R.lo[3]+R.lo[4]||s>R.hi[2]+R.hi[3]+R.hi[4])continue;
   I base=P.c+P.u[0][a]+P.u[1][b]+P.v[0][1][a+b],u[3][12],bound=base;int lo[3],hi[3];
   for(int i=0;i<3;i++){int j=(i+1)%3,k=(i+2)%3;lo[i]=max(R.lo[i+2],s-R.hi[j+2]-R.hi[k+2]);hi[i]=min(R.hi[i+2],s-R.lo[j+2]-R.lo[k+2]);if(j>k)swap(j,k);I best=LLONG_MIN;for(int x=lo[i];x<=hi[i];x++){u[i][x]=P.u[i+2][x]+P.v[0][i+2][a+x]+P.v[1][i+2][b+x]+P.v[j+2][k+2][s-x];best=max(best,u[i][x]);}bound+=best;}
   if(bound+err<0)continue;for(int c=lo[0];c<=hi[0];c++)for(int d=max(lo[1],s-c-hi[2]);d<=min(hi[1],s-c-lo[2]);d++){int e=s-c-d;if(base+u[0][c]+u[1][d]+u[2][e]+err>=0){arg={a,b,c,d,e};return false;}}
  }return true;
 }
 bool conditional(const array<Pot,K/2>&P,const Range&R,Vec&arg){
  static_assert(B>=5&&B<=8);int idx[K],flip[K];for(int i=0;i<K/2;i++){int m=P[i].m;idx[m]=idx[ALL^m]=i;flip[m]=0;flip[ALL^m]=1;}
  int fixed[B-5+1],free[5];vector<int>order(B);iota(order.begin(),order.end(),0);I score[B]{};for(auto&p:P)if(pc(p.m)==2){I delta=*max_element(p.f+p.lo,p.f+p.hi+1)-*min_element(p.f+p.lo,p.f+p.hi+1);for(int j=0;j<B;j++)if(p.m>>j&1)score[j]+=delta;}sort(order.begin(),order.end(),[&](int i,int j){int wi=R.hi[i]-R.lo[i],wj=R.hi[j]-R.lo[j];return wi!=wj?wi<wj:score[i]>score[j];});
  for(int i=0;i<B-5;i++)fixed[i]=order[i];for(int i=0;i<5;i++)free[i]=order[B-5+i];int map[32]={};for(int m=1;m<32;m++){int bit=__builtin_ctz(m);map[m]=map[m^(1<<bit)]|(1<<free[bit]);}
  int fm[1<<(B-5)]={};for(int m=1;m<(1<<(B-5));m++){int bit=__builtin_ctz(m);fm[m]=fm[m^(1<<bit)]|(1<<fixed[bit]);}
  R5 base;for(int i=0;i<5;i++){base.lo[i]=R.lo[free[i]];base.hi[i]=R.hi[free[i]];}Vec x=R.lo;
  auto go=[&](auto&&self,int d,int left)->bool{if(d<B-5){int k=fixed[d],l=R.lo[k],h=R.hi[k],lrest=sum5(base.lo),hrest=sum5(base.hi);for(int i=d+1;i<B-5;i++){lrest+=R.lo[fixed[i]];hrest+=R.hi[fixed[i]];}for(int v=max(l,left-hrest);v<=min(h,left-lrest);v++){x[k]=v;if(!self(self,d+1,left-v))return false;}return true;}
   R5 Rr=base;Rr.s=left;Range rr=R;for(int i=0;i<B-5;i++)rr.lo[fixed[i]]=rr.hi[fixed[i]]=x[fixed[i]];if(!normalize(rr))return true;for(int i=0;i<5;i++){Rr.lo[i]=rr.lo[free[i]];Rr.hi[i]=rr.hi[free[i]];}if(left<sum5(Rr.lo)||left>sum5(Rr.hi))return true;for(int i=0;i<5;i++){Rr.lo[i]=max(Rr.lo[i],left-sum5(Rr.hi)+Rr.hi[i]);Rr.hi[i]=min(Rr.hi[i],left-sum5(Rr.lo)+Rr.lo[i]);}
   int fs[1<<(B-5)]={};for(int m=1;m<(1<<(B-5));m++){int bit=__builtin_ctz(m);fs[m]=fs[m^(1<<bit)]+x[fixed[bit]];}
   auto F=[&](int m,int q){I val=0;for(int n=0;n<(1<<(B-5));n++){int a=map[m]|fm[n],s=q+fs[n];val+=P[idx[a]].f[flip[a]?S-s:s];}return val;};P5 pp;pp.c=F(0,0);for(int i=0;i<5;i++)for(int a=Rr.lo[i];a<=Rr.hi[i];a++)pp.u[i][a]=F(1<<i,a);for(int i=0;i<5;i++)for(int j=i+1;j<5;j++){auto[l,h]=qr5(Rr,i,j);for(int q=l;q<=h;q++)pp.v[i][j][q]=F((1<<i)|(1<<j),q);}
   array<int,5>aa{};cnt.slack++;if(pass5(pp,Rr,aa))return true;arg=x;for(int i=0;i<5;i++)arg[free[i]]=aa[i];return false;
  };return go(go,0,S);
 }
 bool endpoint(int p,int a,int t,const Range&R,Vec&arg){array<Pot,K/2>P{};potentials(p,a,t,R,P);I upper=0;for(auto&v:P)upper+=*max_element(v.f+v.lo,v.f+v.hi+1);if(upper+err<0){cnt.cheap++;return true;}arg=center(R);if(value(P,arg)+err>=0)return false;if(affinePass(P,R))return true;return conditional(P,R,arg);}
 bool verify(int a,int b,Range R){if(!normalize(R))return true;cnt.interval++;int p=(a+b)/2,t=pivot(p,R);Vec arg=center(R);bool l=endpoint(a,a,t,R,arg),r=false;if(l)r=endpoint(b,a,t,R,arg);if(l&&r)return true;int k=-1;for(int i=0;i<B;i++)if(R.hi[i]>R.lo[i]&&(k<0||R.hi[i]-R.lo[i]>R.hi[k]-R.lo[k]))k=i;long double tau=(long double)Q*Q/((Q-a)*(long double)(Q-a)),sv=moments(l?b:a,arg).second;bool zfirst=(b-a>1&&(k<0||b-a>64||sv>=tau-0.1L));if(zfirst){cnt.splitZ++;return verify(a,p,R)&&verify(p,b,R);}if(k>=0){cnt.splitX++;int m=(R.lo[k]+R.hi[k])/2;Range L=R,H=R;L.hi[k]=m;H.lo[k]=m+1;return verify(a,b,L)&&verify(a,b,H);}if(b-a>1){cnt.splitZ++;return verify(a,p,R)&&verify(p,b,R);}cnt.fail++;fails<<"FAIL M "<<M<<" S "<<S<<" a "<<a<<" b "<<b<<" prefix ";for(int v:pre)fails<<v<<' ';fails<<" split ";for(int v:arg)fails<<v<<' ';fails<<" pivot "<<t<<"\n";fails.flush();return false;}
 bool prior(const Range&R){int mi=*min_element(pre.begin(),pre.end()),ma=*max_element(pre.begin(),pre.end());for(int i=0;i<B;i++){mi=min(mi,R.lo[i]+1);ma=max(ma,R.hi[i]+1);}int shortmax=count_if(pre.begin(),pre.end(),[](int l){return l<4;});for(int l:R.lo)shortmax+=l<3;return ma<=5||mi>=5||ma-mi<=2||(c.p>=11&&mi>=4)||(c.p==12&&shortmax<=1);}
 void runPrefix(){for(int w:c.code){assert(pc(w)!=1);if(pc(w)==2){int s=0;for(int j=0;j<(int)pref.size();j++)if(w>>pref[j]&1)s+=pre[j];assert(none_of(var.begin(),var.end(),[&](int i){return (w>>i)&1;}));if(s<3)return;}}makeTerms();int P=accumulate(pre.begin(),pre.end(),0);int hi=mark<0?11:pre[0]-1;makeCaps(P);for(S=0;S<=min(hi*B,maxM-P-B);S++){M=P+S+B;Range R;R.lo.fill(0);R.hi.fill(hi);cnt.profiles++;if(!normalize(R)){cnt.dominated++;cnt.covered++;continue;}if(prior(R)){cnt.prior++;continue;}int girth=100;for(int w:c.code){if(!w)continue;int outside=0,m=0;for(int i=0;i<(int)pref.size();i++)if(w>>pref[i]&1)outside+=pre[i];for(int i=0;i<B;i++)if(w>>var[i]&1)m|=1<<i;int lo=0,hi=0;for(int j=0;j<B;j++)if(m>>j&1)lo+=R.lo[j];else hi+=R.hi[j];girth=min(girth,outside+pc(m)+max(lo,S-hi));}int k=min({8,M-6,girth-2});assert(k>=1);int a=starts[M-5][k],b=endsZ[M-5][k];assert(b>=a&&a>0);if(a>=b){cnt.covered++;continue;}vector<int>cuts{a,b};for(int x:{2560,2816,3008,3136,3264,3392,3520,3648,3712})if(a<x&&x<b)cuts.push_back(x);sort(cuts.begin(),cuts.end());bool ok=true;for(int i=0;i+1<(int)cuts.size();i++)if(!verify(cuts[i],cuts[i+1],R)){ok=false;break;}if(ok)cnt.covered++;}}
 void rec(int d,int s){if(d==(int)pref.size()){runPrefix();return;}for(int l=(d?1:minFirst);l<=(d?(mark<0?12:pre[0]):maxFirst)&&s+l+(int)pref.size()-1-d+B<=maxM;l++){pre[d]=l;if(canonical(d+1))rec(d+1,s+l);}}
 void print(){cerr<<"core "<<c.id<<" block "<<B<<" first "<<minFirst<<' '<<maxFirst<<" maxM "<<maxM<<" aut "<<ap.size()<<" norm "<<norm<<" profiles "<<cnt.profiles<<" prior "<<cnt.prior<<" covered "<<cnt.covered<<" fail "<<cnt.fail<<" nodes "<<cnt.interval<<" cheap "<<cnt.cheap<<" affine "<<cnt.aff<<" slack "<<cnt.slack<<" dominated "<<cnt.dominated<<" splitZ "<<cnt.splitZ<<" splitX "<<cnt.splitX<<" leaf "<<cnt.leaf<<"\n";}
};
int main(int argc,char**argv){if(argc!=9&&argc!=10){cerr<<"usage: ./block cores.txt CORE FIRSTLO FIRSTHI MAXM block-indexes-csv bounds failfile [max-mark]\n";return 2;}auto cs=load(argv[1]);int core=stoi(argv[2]),a=stoi(argv[3]),b=stoi(argv[4]),mm=stoi(argv[5]);vector<int>var;stringstream v(argv[6]);string x;while(getline(v,x,','))var.push_back(stoi(x));ifstream ff(argv[7]);int d,k,a0,b0;long long nn;while(ff>>d>>k>>a0>>b0>>nn){assert(d>=1&&d<=50&&k>=1&&k<=8);starts[d][k]=a0;endsZ[d][k]=b0;}for(int p=0;p<=Q;p++){PW[p][0]=W;for(int e=1;e<=55;e++)PW[p][e]=PW[p][e-1]*p/Q;}Worker w(cs.at(core),var,a,b,mm,argv[8],argc==10?stoi(argv[9]):-1);w.rec(0,0);w.print();return w.cnt.fail?1:0;}
