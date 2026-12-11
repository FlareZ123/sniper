#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <fstream>
#include <map>
#include <queue>
#include <vector>
#include <chrono>
#include <climits>
using I=int64_t;using U=uint32_t;
const U poly[]={0,0,7,11,19,37,67,131,285,529,1033,2053,4179,8219,16427,32771,65581,131081,262273,524327,1048585,2097157,4194307,8388641,16777351,33554441,67108935,134217767,268435465};
struct Row{I mi,ma;int ti,ta;I gap()const{return ma-mi;}};
struct Interval{int a,b;I up;bool operator<(const Interval&o)const{return up<o.up;}};
struct Range{I lo,hi;};
struct Engine{
 int k,N,M,H,B,T;U p;std::vector<uint8_t>a;std::vector<int> pref;std::vector<I> lo,hi,ub;std::map<int,Row> rows;I best=-1;uint64_t nodes=0,leaves=0,points=0,full_scans=0,horizon_prunes=0;bool verbose=true;
 Engine(int kk,U pp,int bb):k(kk),N(1<<k),M(N-1),H(M/2),B(std::min(bb,N)),T(N/B),p(pp),a(M),pref(size_t(T+1)*k),lo(size_t(2*T)*k),hi(size_t(2*T)*k){assert(k>=2&&k<=28&&B>0&&(B&(B-1))==0&&(p>>k)==1);std::vector<uint8_t> seen(N);U s=1;for(int t=0;t<M;t++){assert(s&&s<U(N)&&!seen[s]);seen[s]=1;a[t]=31-__builtin_clz(s);s<<=1;if(s&N)s^=p;}assert(s==1);
 I d[28]={};int c[28]={};for(int t=0;t<N;t++){int b=t/B,off=t%B;I* l=&lo[size_t(T+b)*k];I* h=&hi[size_t(T+b)*k];if(!off){std::copy(c,c+k,&pref[size_t(b)*k]);std::copy(d,d+k,l);std::copy(d,d+k,h);}else{for(int j=0;j<k;j++){l[j]=std::min(l[j],d[j]);h[j]=std::max(h[j],d[j]);}}if(t==M)break;int x=a[t];++c[x];for(int j=0;j<k;j++)d[j]-=I(1)<<j;d[x]+=M;}
 for(int j=0;j<k;j++){assert(c[j]==1<<j);assert(d[j]==0);}std::copy(c,c+k,&pref[size_t(T)*k]);
 for(int v=T-1;v;--v){I*l=&lo[size_t(v)*k];I*h=&hi[size_t(v)*k];for(int j=0;j<k;j++){l[j]=std::min(lo[size_t(2*v)*k+j],lo[size_t(2*v+1)*k+j]);h[j]=std::max(hi[size_t(2*v)*k+j],hi[size_t(2*v+1)*k+j]);}}
 }
 void getvec(int t,int r,I*d)const{assert(0<=t&&t<=M&&0<=r&&r<=M);if(t==M)t=0;int s=t+r,wrap=s>=M;if(wrap)s-=M;const int *p0=&pref[size_t(t/B)*k],*p1=&pref[size_t(s/B)*k];for(int j=0;j<k;j++)d[j]=I(M)*(p1[j]-p0[j]+(wrap?(1<<j):0))-I(r)*(1<<j);for(int u=(s/B)*B;u<s;u++)d[a[u]]+=M;for(int u=(t/B)*B;u<t;u++)d[a[u]]-=M;}
 I value(int t,int r){I d[28];getvec(t,r,d);I v=0;for(int j=0;j<k;j++)v+=std::max(I(0),d[j]);++points;return v;}
 static void observe(Row& R,int t,I z){if(z<R.mi){R.mi=z;R.ti=t;}if(z>R.ma){R.ma=z;R.ta=t;}}
 void addrow(int r,Row R){rows[r]=R;if(R.gap()>best){best=R.gap();if(verbose)std::cerr<<"incumbent "<<rows.size()<<" r="<<r<<" gap="<<best<<" normalized="<<double(best)/M/std::sqrt(N)<<" nodes="<<nodes<<" points="<<points<<std::endl;}}
 Row scan(int r){auto it=rows.find(r);if(it!=rows.end())return it->second;++full_scans;I d[28];getvec(0,r,d);I z=0;for(int j=0;j<k;j++)z+=std::max(I(0),d[j]);Row R{z,z,0,0};int s=r%M;for(int t=0;t<M-1;t++){int x=a[t],y=a[s];if(++s==M)s=0;if(x!=y){I u=d[x],v=d[y];d[x]-=M;d[y]+=M;z+=std::max(I(0),d[x])-std::max(I(0),u)+std::max(I(0),d[y])-std::max(I(0),v);}observe(R,t+1,z);}addrow(r,R);return R;}
 void build_upper(int extra){std::vector<int> lens;for(int i=1;i<=H;){lens.push_back(i);if(extra>=1&&I(3)*i<=H)lens.push_back(3*i);if(extra>=2&&I(5)*i<=H)lens.push_back(5*i);if(i>H/2)break;i*=2;}std::sort(lens.begin(),lens.end());lens.erase(std::unique(lens.begin(),lens.end()),lens.end());std::vector<I>w;for(int r:lens)w.push_back(scan(r).ma);ub.assign(H+1,0); // First compute subadditive envelope, THEN monotone maximum.
 for(int q=1;q<=H;q++){I u=I(M)*q;for(size_t i=0;i<lens.size()&&lens[i]<=q;i++)u=std::min(u,w[i]+ub[q-lens[i]]);ub[q]=u;}
 for(int q=1;q<=H;q++)ub[q]=std::max(ub[q],ub[q-1]);if(verbose)std::cerr<<"upper ready lengths="<<lens.size()<<std::endl;
 }
 I Ubound(int q)const{assert(q>=0&&q<=H);return ub[q];}
 // Cover all prefix positions in a cyclic interval of count positions by <=3 blocks of size step.
 // Period is M, while the dyadic array also stores P(M)=P(0).
 int cover(int start,int count,int step,int*ids)const{assert(start>=0&&start<M&&count>=1&&step>=count&&step>=B&&step<=N);int base=N/step;int s=start/step;int end=start+count-1;int z=0;ids[z++]=base+s;if(end<M){int e=end/step;if(e!=s)ids[z++]=base+e;}else{int e=(M-1)/step;if(e!=s)ids[z++]=base+e;int e2=(end-M)/step;assert(e2==0);if(s!=0)ids[z++]=base;}return z;}
 Range box(int node,int l,int len,int r0,int r1){++nodes;int count=len+(r1-r0);int step=len;while(step<count&&step<N)step*=2;if(count>M||step<count)return {0,I(M)*H};int s=(l+r0)%M;int ids[3];int nz=cover(s,count,step,ids);const I*L=&lo[size_t(node)*k];const I*Hh=&hi[size_t(node)*k];const I*L0=&lo[size_t(ids[0])*k];const I*H0=&hi[size_t(ids[0])*k];const I*L1=&lo[size_t(ids[nz>1?1:0])*k];const I*H1=&hi[size_t(ids[nz>1?1:0])*k];const I*L2=&lo[size_t(ids[nz>2?2:0])*k];const I*H2=&hi[size_t(ids[nz>2?2:0])*k];I pl=0,ph=0,nl=0,nh=0;for(int j=0;j<k;j++){I x=std::min({L0[j],L1[j],L2[j]})-Hh[j],y=std::max({H0[j],H1[j],H2[j]})-L[j];pl+=std::max(I(0),x);ph+=std::max(I(0),y);nl+=std::max(I(0),-y);nh+=std::max(I(0),-x);}return {std::max(pl,nl),std::min(ph,nh)};}
 void leafscan(int l,int len,int r,Row&R){++leaves;I d[28];getvec(l,r,d);I z=0;for(int j=0;j<k;j++)z+=std::max(I(0),d[j]);observe(R,l,z);int s=(l+r)%M;int t=l;for(int off=1;off<len;off++){int x=a[t],y=a[s];++t;if(++s==M)s=0;if(x!=y){I u=d[x],v=d[y];d[x]-=M;d[y]+=M;z+=std::max(I(0),d[x])-std::max(I(0),u)+std::max(I(0),d[y])-std::max(I(0),v);}observe(R,t==M?0:t,z);}points+=len;}
 void visit(int node,int l,int len,int r,Range Q,Row&R){if(Q.hi<=R.ma&&Q.lo>=R.mi)return;if(len<=B){leafscan(l,len,r,R);return;}int half=len/2;Range x=box(node*2,l,half,r,r),y=box(node*2+1,l+half,half,r,r);auto priority=[&](Range z){return std::max(z.hi-R.ma,R.mi-z.lo);};if(priority(x)>=priority(y)){visit(node*2,l,half,r,x,R);visit(node*2+1,l+half,half,r,y,R);}else{visit(node*2+1,l+half,half,r,y,R);visit(node*2,l,half,r,x,R);}}
 Row eval(int r){auto it=rows.find(r);if(it!=rows.end())return it->second;if(r==0){Row R{0,0,0,0};addrow(0,R);return R;}Row R{INT64_MAX,-1,0,0};auto seed=[&](int t){observe(R,t,value(t,r));};auto near=rows.lower_bound(r);if(near!=rows.end()){seed(near->second.ti);seed(near->second.ta);}if(near!=rows.begin()){auto prev=std::prev(near);seed(prev->second.ti);seed(prev->second.ta);}for(int j=0;j<64;j++)seed(int(I(j)*M/64));visit(1,0,N,r,{0,I(M)*H},R);addrow(r,R);return R;}
 // Standard Lipschitz bound, and stronger separate bounds on max and min.
 template<class F,class G>I maxmin(int d,F f,G g){assert(d>=2);int l=1,h=d-1;while(l<h){int m=(l+h)/2;if(f(m)<g(m))l=m+1;else h=m;}I u=std::min(f(l),g(l));if(l>1)u=std::max(u,std::min(f(l-1),g(l-1)));return u;}
 I bound(int a0,int b0){if(b0-a0<=1)return -1;int d=b0-a0;Row x=rows.at(a0),y=rows.at(b0);I l=maxmin(d,[&](int h){return x.gap()+2*Ubound(h);},[&](int h){return y.gap()+2*Ubound(d-h);});I ma=maxmin(d,[&](int h){return x.ma+Ubound(h);},[&](int h){return y.ma+Ubound(d-h);});I mi=std::max(I(0),-maxmin(d,[&](int h){return -x.mi+Ubound(h);},[&](int h){return -y.mi+Ubound(d-h);}));return std::min(l,ma-mi);}
 // Optional direct certificate for interval: known lower bound on min, test max over all t,r.
 bool upper_below(int node,int l,int len,int r0,int r1,I cutoff,Range Q,uint64_t &budget){if(Q.hi<cutoff)return true;if(!budget||len<=std::max(B,2*(r1-r0+1)))return false;--budget;int half=len/2;Range x=box(node*2,l,half,r0,r1),y=box(node*2+1,l+half,half,r0,r1);if(x.hi>=y.hi)return upper_below(node*2,l,half,r0,r1,cutoff,x,budget)&&upper_below(node*2+1,l+half,half,r0,r1,cutoff,y,budget);return upper_below(node*2+1,l+half,half,r0,r1,cutoff,y,budget)&&upper_below(node*2,l,half,r0,r1,cutoff,x,budget);}
 bool direct_prune(int a0,int b0){int d=b0-a0;if(d<=1)return true;Row x=rows.at(a0),y=rows.at(b0);I mi=std::max(I(0),-maxmin(d,[&](int h){return -x.mi+Ubound(h);},[&](int h){return -y.mi+Ubound(d-h);}));uint64_t budget=2048;bool ok=upper_below(1,0,N,a0+1,b0-1,best+mi,{0,I(M)*H},budget);if(ok)++horizon_prunes;return ok;}
 void solve(int grid,bool direct){for(int j=0;j<=grid;j++)eval(int(I(j)*H/grid));std::priority_queue<Interval>queue;auto add=[&](int a0,int b0){I q=bound(a0,b0);if(q>=best)queue.push({a0,b0,q});};for(auto it=rows.begin();it!=rows.end();){int l=it->first;++it;if(it!=rows.end())add(l,it->first);}size_t processed=0;while(!queue.empty()&&queue.top().up>=best){auto v=queue.top();queue.pop();if(direct&&direct_prune(v.a,v.b))continue;int m=(v.a+v.b)/2;eval(m);add(v.a,m);add(m,v.b);if(++processed%500==0&&verbose)std::cerr<<"progress evals="<<rows.size()<<" queue="<<queue.size()<<" bound="<<(queue.empty()?0:queue.top().up)<<" nodes="<<nodes<<" leaves="<<leaves<<" points="<<points<<" horizon_prunes="<<horizon_prunes<<std::endl;}
 std::cout<<"k="<<k<<" p="<<p<<" M="<<M<<" gap="<<best<<"/"<<M<<" normalized="<<double(best)/M/std::sqrt(N)<<" evaluations="<<rows.size()<<" points="<<points<<" nodes="<<nodes<<" leaves="<<leaves<<" full="<<full_scans<<" horizon_prunes="<<horizon_prunes<<" maximizers";for(auto [r,R]:rows)if(R.gap()==best)std::cout<<" "<<r<<":"<<R.ti<<":"<<R.ta;std::cout<<std::endl;
 }
};
int main(int argc,char**argv){assert(argc>=2);int k=atoi(argv[1]);assert(k>=2&&k<=28);U p=argc>2?strtoul(argv[2],nullptr,0):poly[k];int B=argc>3?atoi(argv[3]):32;int extra=argc>4?atoi(argv[4]):1;bool direct=argc>5?atoi(argv[5]):true;Engine e(k,p,B);e.build_upper(extra);if(argc>6){for(int i=6;i<argc;i++){int r=atoi(argv[i]);auto R=e.eval(r);std::cout<<r<<" "<<R.mi<<" "<<R.ma<<" "<<R.ti<<" "<<R.ta<<" points="<<e.points<<std::endl;}return 0;}e.solve(128,direct);}
