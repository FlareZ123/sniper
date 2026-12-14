// Exact robust FIFO transfer with visible Ferrers ranks and adaptive compressed tail runs.
// Agent 38, issue 4208, Dec 2026. C++17 + OpenMP.
#include <bits/stdc++.h>
#include <omp.h>
using namespace std;
using I=int64_t;using U=uint64_t;using V=int16_t;
const int CAP=32760,INF=32767;
int n,t,L,K,A,KT,KY,G,sg,num,den,H,Q0,Q; bool countmode=false;
int pc(int m){return __builtin_popcount((unsigned)m);} int fl(int z,int e){return z>=0?z/e:-((-z+e-1)/e);}
int qr(int b){return max(Q0,Q-(L-b));}
struct Perm{vector<U> v;unordered_map<U,int> ix;vector<int> old,young;};Perm P[13];
vector<int> masks[13][13];int rk[13][1<<12];
U canon(const int* p,int b){int used=0;U w=0;for(int j=0;j<b;j++){int a=p[j];if(j>=K&&a>=A)a=31-__builtin_clz((unsigned)(((1<<b)-1)^used));assert(!(used>>a&1));used|=1<<a;w|=U(a)<<(4*j);}return w;}
void permgen(int b,int j,int used,U w){if(j==b){P[b].ix.emplace(w,P[b].v.size());P[b].v.push_back(w);return;}int left=((1<<b)-1)^used,top=left?31-__builtin_clz((unsigned)left):-1;for(int a=0;a<b;a++)if((left>>a&1)&&(j<K||a<A||a==top))permgen(b,j+1,used|(1<<a),w|(U(a)<<(4*j)));}
void setupperm(){for(int b=0;b<=min(t,L);b++)permgen(b,0,0,0);for(int b=0;b<min(t,L);b++){auto &p=P[b];p.old.resize(p.v.size()*(b+1));p.young.resize(p.old.size());for(size_t q=0;q<p.v.size();q++)for(int j=0;j<=b;j++){int aa[12],bb[12];for(int i=0,k=0;i<=b;i++){if(i==j){aa[i]=0;bb[i]=b;}else{int a=p.v[q]>>(4*k++)&15;aa[i]=a+1;bb[i]=a;}}p.old[q*(b+1)+j]=P[b+1].ix.at(canon(aa,b+1));p.young[q*(b+1)+j]=P[b+1].ix.at(canon(bb,b+1));}}}
// Runs R_0,...,R_{D}; projected code stores labels 0,...,q-1, and q for all later runs.
// The untracked middle ages are put in nondecreasing run-label order.
struct TS{bool made=false;vector<U> v;unordered_map<U,int> ix;vector<int> lead;};TS ts[13][10];
U runCanon(U w,int h,int q){int a[12];for(int j=0;j<h;j++)a[j]=min(q,int(w>>(4*j)&15));int l=min(KT,h),r=max(l,h-KY);sort(a+l,a+r);U z=0;for(int j=0;j<h;j++)z|=U(a[j])<<(4*j);return z;}
void runGen(TS &s,int h,int q,int j,U w){if(j==h){s.ix.emplace(w,s.v.size());s.v.push_back(w);int c=0;for(int k=0;k<h;k++)c+=(w>>(4*k)&15)==0;s.lead.push_back(c);return;}int l=min(KT,h),r=max(l,h-KY);int lower=(j>l&&j<r)?(w>>(4*(j-1))&15):0;for(int z=lower;z<=min(q,G-h);z++)runGen(s,h,q,j+1,w|(U(z)<<(4*j)));}
TS& getTS(int h,int q){assert(h>=0&&h<=G&&q>=0&&q<10);auto &s=ts[h][q];if(!s.made){s.made=true;runGen(s,h,q,0,0);}return s;}
int tyid(int h,int q,U w){return getTS(h,q).ix.at(runCanon(w,h,q));}
U insert(U w,int h,int j,bool old,int q){U z=0;for(int a=0;a<h;a++){int r=w>>(4*a)&15;if(r>=j)r--;z|=U(min(r,q))<<(4*(a+old));}z|=U(min(j-1,q))<<(old?0:4*h);return z;}
// A frozen record E gives the exact common row and all full-predecessor redirects.
// The first q+2 frozen runs suffice; all later holes yield identical projected scores.
struct E {int part,vis,r,far,farold;uint8_t nh,wt[8];int nw[8],ow[8];int redwt;bool farrest;};
vector<E> es[13][13];
int typ(int p,int b){return getTS(p-b,qr(b)).v.size();}
void setupE(){for(int p=0;p<t;p++)for(int b=max(0,p-G);b<=min(L,p);b++){int h=p-b,D=G-h,q=qr(b),qv=b<L?qr(b+1):q;getTS(h,q);getTS(h,qv);if(!D){}else getTS(h+1,q);if(q==0&&qv==0)continue;int ex=max(q+2,qv);auto &ext=getTS(h,ex);for(U w:ext.v){int cnt[12]={};for(int a=0;a<h;a++)cnt[w>>(4*a)&15]++;E e{};e.part=tyid(h,q,w);e.vis=tyid(h,qv,w);e.r=cnt[0];e.nh=min(q,D);e.far=G-e.r;e.farold=-1;e.redwt=0;e.farrest=false;for(int j=1;j<=e.nh;j++){e.wt[j-1]=1+cnt[j];e.far-=e.wt[j-1];e.nw[j-1]=tyid(h+1,q,insert(w,h,j,false,q));e.ow[j-1]=tyid(h+1,q,insert(w,h,j,true,q));}if(D>q){e.nw[e.nh]=tyid(h+1,q,insert(w,h,q+1,false,q));e.farold=tyid(h+1,q,insert(w,h,q+1,true,q));e.redwt=1+cnt[q+1];e.farrest=D>q+1;}else assert(e.far==0);es[p][b].push_back(e);}}}
I base[13][13],sz[13];vector<V> f[13],out[13];
I index(int p,int b,int m,int s){assert(base[p][b]>=0);return base[p][b]+(I(rk[p][s])*masks[L][b].size()+rk[L][m])*P[b].v.size()*typ(p,b);}
void setup(){for(int b=0;b<=max(L,t);b++)for(int m=0;m<(1<<b);m++){int c=pc(m);rk[b][m]=masks[b][c].size();masks[b][c].push_back(m);}setupperm();memset(base,-1,sizeof base);I all=0;for(int p=0;p<=t;p++){I z=0;for(int b=max(0,p-G);b<=min(L,p);b++){base[p][b]=z;z+=I(masks[p][b].size())*masks[L][b].size()*P[b].v.size()*typ(p,b);}sz[p]=z;all+=z;}cerr<<"states "<<sz[t]<<" total "<<all<<" bytes "<<4*all<<endl;if(all>850000000LL)throw runtime_error("memory cap");setupE();for(int p=0;p<=t;p++){f[p].resize(sz[p]);out[p].resize(sz[p]);}}
int Rfirst(int p,int b,int m,int z){int v=((1<<L)-1)^m;if(v)return __builtin_ctz((unsigned)v);int h=p-b,q=qr(b);if(q>0)return L+getTS(h,q).lead[z];return L+(sg>0?h:0);}
void init(bool oracle){int d=max({1,abs(num),abs(num-den*t)});for(int p=0;p<=t;p++)for(int b=max(0,p-G);b<=min(L,p);b++){int Z=typ(p,b);for(int s:masks[p][b])for(int m:masks[L][b]){I i=index(p,b,m,s);for(size_t q=0;q<P[b].v.size();q++)for(int z=0;z<Z;z++){I j=i+q*Z+z;f[p][j]=countmode?sg*CAP:oracle?int((j*7919+p*53+12345)%201)-100:fl(CAP*sg*(num-den*Rfirst(p,b,m,z)),d);}}}}
void put(V &x,int z,int e){int a=fl(z,e);if(a<x)x=a;}
void fiber(int p,int s,int div,bool full){int b=pc(s),h=p-b;if(b>L||h>G)return;int Z=typ(p,b),nh=L-b,qb=qr(b),qv=b<L?qr(b+1):qb;int Zvis=nh?typ(p+1,b+1):0,Ztail=h<G?typ(p+1,b):0;auto &next=f[p+1];int holes[12],gap[12];const V *wptr[12];V *optr[12];vector<int> pp(max(1,Zvis));
for(int m:masks[L][b]){int k=0;for(int j=0;j<L;j++)if(!(m>>j&1))holes[k++]=j;assert(k==nh);for(int j=0;j<nh;j++)gap[j]=(j+1<nh?holes[j+1]:L)-holes[j];I src[12],dst[12];for(int j=0;j<nh;j++){int m1=m|(1<<holes[j]);src[j]=index(p+1,b+1,m1,s|(1<<p));if(full)dst[j]=index(p+1,b+1,m1,(s<<1)|1);}I srcTail=h<G?index(p+1,b,m,s):-1;I dstTail=full&&h<G?index(p+1,b,m,s<<1):-1;I dstPart=full?-1:index(p,b,m,s);
for(size_t q=0;q<P[b].v.size();q++){for(int j=0;j<nh;j++){int rank=holes[j]-j;wptr[j]=&next[src[j]+I(P[b].young[q*(b+1)+rank])*Zvis];if(full)optr[j]=&out[p+1][dst[j]+I(P[b].old[q*(b+1)+rank])*Zvis];}const V *tail=h<G?&next[srcTail+q*Ztail]:nullptr;V *oldtail=full&&h<G?&out[p+1][dstTail+q*Ztail]:nullptr;V *part=full?nullptr:&out[p][dstPart+q*Z];
if(qb==0&&qv==0){assert(Z==1&&(nh==0||Zvis==1)&&(h==G||Ztail==1));int v=h<G?tail[0]:0,z=nh?wptr[nh-1][0]:0,p0=G*v;for(int j=0;j<nh;j++)p0+=gap[j]*wptr[j][0];int slope=z-v;int row=p0+(h==G?h*slope:min(0,h*slope));if(!full){part[0]=fl(row,div);continue;}for(int j=0;j<nh;j++){int d=(j?wptr[j-1][0]:0)-wptr[j][0];int a=slope+(j==nh-1?d:0);put(optr[j][0],p0+gap[j]*d+(h==G?h*a:min(0,h*a)),div);}if(h<G)put(oldtail[0],p0+(h+1==G?(h+1)*slope:min(0,(h+1)*slope)),div);continue;}
if(!full)fill(part,part+Z,INF);if(nh){for(int a=0;a<Zvis;a++){int val=0;for(int j=0;j<nh;j++)val+=gap[j]*wptr[j][a];pp[a]=val;}}else pp[0]=0;
for(const E &e:es[p][b]){int z=nh?wptr[nh-1][e.vis]:0,row=(nh?pp[e.vis]:0)+e.r*z;for(int j=0;j<e.nh;j++)row+=e.wt[j]*tail[e.nw[j]];if(e.far)row+=e.far*tail[e.nw[e.nh]];
if(!full){put(part[e.part],row,div);continue;}for(int j=0;j<nh;j++){int d=(j?wptr[j-1][e.vis]:0)-wptr[j][e.vis];put(optr[j][e.vis],row+(gap[j]+(j==nh-1?e.r:0))*d,div);}int prev=z;for(int j=0;j<e.nh;j++){int v=tail[e.nw[j]];put(oldtail[e.ow[j]],row+e.wt[j]*(prev-v),div);prev=v;}if(e.farold>=0){int v=tail[e.nw[e.nh]];put(oldtail[e.farold],row+e.redwt*(prev-v),div);if(e.farrest)put(oldtail[e.farold],row,div);}}
}}}
void step(int e){for(int p=0;p<t;p++){
#pragma omp parallel for schedule(dynamic,1)
for(int s=0;s<(1<<p);s++)fiber(p,s,e,false);}fill(out[t].begin(),out[t].end(),INF);
#pragma omp parallel for schedule(dynamic,1)
for(int s=0;s<(1<<(t-1));s++)fiber(t-1,s,e,true);for(int p=0;p<=t;p++)f[p].swap(out[p]);}
pair<int,int> range(){int lo=INF,hi=-INF;for(int p=0;p<=t;p++){int a=INF,b=-INF;
#pragma omp parallel for reduction(min:a) reduction(max:b)
for(I j=0;j<sz[p];j++){a=min(a,int(f[p][j]));b=max(b,int(f[p][j]));}lo=min(lo,a);hi=max(hi,b);}assert(lo>=-CAP&&hi<=CAP);return {lo,hi};}
void dump(int stage){for(int p=0;p<=t;p++)for(int b=max(0,p-G);b<=min(L,p);b++){int h=p-b,Z=typ(p,b);auto &ty=getTS(h,qr(b));for(int s:masks[p][b])for(int m:masks[L][b]){I j=index(p,b,m,s);for(size_t q=0;q<P[b].v.size();q++)for(int i=0;i<Z;i++)cout<<stage<<" "<<p<<" "<<m<<" "<<s<<" "<<P[b].v[q]<<" "<<ty.v[i]<<" "<<f[p][j+q*Z+i]<<"\n";}}}
int main(int argc,char **argv){if(argc!=14){cerr<<"n t L K A KT KY Q0 Q sign num den H (H=-1 oracle)\n";return 1;}int *v[]={&n,&t,&L,&K,&A,&KT,&KY,&Q0,&Q,&sg,&num,&den,&H};for(int i=0;i<13;i++)*v[i]=atoi(argv[i+1]);G=n-L;assert(t>=1&&t<=11&&t<n&&L>=0&&L<=11&&L<=n&&den>0&&Q>=0&&Q<=5&&Q0>=0&&Q0<=5);countmode=getenv("COUNT")!=nullptr;setup();init(H<0);if(H<0){dump(0);step(1);dump(1);return 0;}auto start=chrono::steady_clock::now();int e=1;bool ok=true;for(int i=0;i<=H;i++){auto [lo,hi]=range();int emp=f[0][0];cout<<i<<" "<<lo<<" "<<hi<<" "<<emp<<" "<<e<<" "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;if(!countmode){if(i>=23&&emp<=0)ok=false;if(lo>0&&i>=23){cout<<"POSITIVE "<<ok<<endl;break;}}if(i==H)break;e=max(1,(n*max(abs(lo),abs(hi))+CAP-1)/CAP);step(e);if(countmode){I diff=LLONG_MAX;for(int p=0;p<=t;p++){I d0=LLONG_MAX;
#pragma omp parallel for reduction(min:d0)
for(I j=0;j<sz[p];j++)d0=min(d0,I(den)*e*f[p][j]-I(num)*out[p][j]);diff=min(diff,d0);}cout<<"ratio slack "<<diff<<endl;if(diff>=0&&i>=23){cout<<"CYCLE "<<i<<endl;break;}}} }
