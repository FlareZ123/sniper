// Agent25: exact signed common-completion transfer with spatial capacities
// and absolute chronological age buckets; anonymous-age capacity tail groups.
// Single reverse phase trajectory; exact first K occupied visible ages.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <functional>
#include <limits>
#include <map>
#include <memory>
#include <numeric>
#include <random>
#include <string>
#include <tuple>
#include <vector>
#include <omp.h>
#include <unistd.h>
#include <fcntl.h>
#include <cerrno>
using namespace std;
using I=int64_t;using V=int16_t;using U=uint64_t;
constexpr int J=19,Q=6553,BS=6,E=9,CAP=(2*Q-1)<<(BS+E),SENT=32767;
constexpr U BAD=~U(0);constexpr uint32_t BAD32=~uint32_t(0);
int n,t,C,B,signum,H,G,A,GA,M,N,divisor;U magic,offset;bool needrate;vector<int> cap,stride,sitegroup;
int ctz(unsigned m){assert(m);return __builtin_ctz(m);}
inline V encode(int x){assert(signum*x>0&&abs(x)<=CAP);unsigned m=abs(x);assert(m>=unsigned(Q<<BS));int e=0;while(e<E&&m>=unsigned(Q<<(BS+e+1)))e++;unsigned step=1u<<(BS+e),a=(m+(signum<0?step-1:0))>>(BS+e),c=e*Q+a-Q;assert(c<=(E+1)*Q-1);return V(signum>0?int(c)-32768:32766-int(c));}
inline int decode(V v){assert(v!=SENT);unsigned c=signum>0?unsigned(int(v)+32768):unsigned(32766-int(v));assert(c<=(E+1)*Q-1);return signum*int((Q+c%Q)<<(BS+c/Q));}
void setdiv(int d){divisor=d;offset=U(CAP)*d;magic=d>1?UINT64_MAX/d+1:0;assert(2*(__uint128_t)CAP*d*d<(__uint128_t(1)<<64));}
inline V down(I z){I zz=z+I(offset);assert(zz>=0);U q=divisor>1?U((__uint128_t(zz)*magic)>>64):zz;I r=I(q)-CAP;assert(-CAP<=r&&r<=CAP);return encode(int(r));}
struct Rate{I a=0,b=1;bool have=false;void add(I x,I y){x*=signum;y*=signum;assert(x>0&&y>0);if(!have||(signum>0?__int128(x)*b<__int128(a)*y:__int128(x)*b>__int128(a)*y)){a=x;b=y;have=true;}}
 void merge(const Rate&r){if(r.have&&(!have||(signum>0?__int128(r.a)*b<__int128(a)*r.b:__int128(r.a)*b>__int128(a)*r.b)))*this=r;}};
struct Shape{int b,ell;unsigned starts;};vector<Shape> shapes;
struct Ext{int s,d,jo,jn;};vector<Ext> exts;
struct Occ{int shape=-1,total=0;array<uint8_t,J> c{},rank{};array<int,J> ext;};vector<Occ> occ;
vector<int> colored[J][J];
map<tuple<int,int,unsigned>,int> shapekey;map<tuple<int,int,int,int>,int> extkey;
int shapeid(int b,int ell,unsigned starts){auto key=make_tuple(b,ell,starts);auto it=shapekey.find(key);if(it!=shapekey.end())return it->second;int id=shapes.size();shapes.push_back({b,ell,starts});shapekey.emplace(key,id);return id;}
int extid(int s,int d,int jo,int jn){auto key=make_tuple(s,d,jo,jn);auto it=extkey.find(key);if(it!=extkey.end())return it->second;int id=exts.size();exts.push_back({s,d,jo,jn});extkey.emplace(key,id);return id;}
void prepare_occ(){M=cap.size();assert(M<=18);N=1;for(int a:cap){assert(a>=1&&a<=18&&N<=1000000/(a+1));stride.push_back(N);N*=a+1;}assert(accumulate(cap.begin(),cap.end(),0)+G==n);GA=G+accumulate(cap.begin()+A,cap.end(),0);for(int i=0;i<M;i++)for(int x=0;x<cap[i];x++)sitegroup.push_back(i);for(int x=0;x<G;x++)sitegroup.push_back(M);
 occ.resize(N);for(int m=0;m<N;m++){auto &o=occ[m];int b=0,ell=0;unsigned starts=0;for(int i=0;i<M;i++){int x=m/stride[i]%(cap[i]+1);o.c[i]=x;o.rank[i]=b;o.total+=x;if(x&&i<A){starts|=1u<<b;b+=x;}}ell=min(b,C);o.ext.fill(-1);if(o.total<=t){o.shape=shapeid(b,ell,starts);int color=0;for(int i=0;i<M;i++)color+=i*o.c[i];colored[o.total][color%max(1,M)].push_back(m);}}
 for(int m=0;m<N;m++){auto&o=occ[m];if(o.shape<0)continue;if(G)o.ext[M]=extid(o.shape,o.shape,-1,-1);if(o.total==t)continue;for(int i=0;i<M;i++)if(o.c[i]<cap[i]){int z=m+stride[i];assert(occ[z].shape>=0);o.ext[i]=i<A?extid(o.shape,occ[z].shape,o.rank[i],o.rank[i]+o.c[i]):extid(o.shape,o.shape,-1,-1);}}
}
struct Board{
 int p;array<unsigned,J> group{};vector<vector<U>> pat;vector<U> off;U size=0;vector<V> val;
 Board(int p_,int first,bool scores):p(p_),pat(shapes.size()),off(N,BAD){
  for(int a=0;a<p;a++)for(int z=0;z<p;z++)if((first+a)/B==(first+z)/B)group[a]|=1u<<z;
  for(size_t id=0;id<shapes.size();id++){auto s=shapes[id];if(s.b>p||p-s.b>GA)continue;auto &v=pat[id];function<void(int,unsigned,U,int)> rec=[&](int j,unsigned unused,U code,int prev){if(j==s.b){v.push_back(code);return;}int lo=(s.starts>>j&1)?0:prev+1;for(unsigned a=unused;a;){int z=ctz(a);if(z>=lo)rec(j+1,unused^(1u<<z),code|(U(z)<<(4*j)),z);a&=~(j<s.ell?(1u<<z):group[z]);}};rec(0,(1u<<p)-1,0,-1);sort(v.begin(),v.end());assert(adjacent_find(v.begin(),v.end())==v.end()&&v.size()<BAD32);}
  for(int m=0;m<N;m++){int id=occ[m].shape;if(id>=0&&occ[m].total<=p&&p-occ[m].total<=G&&!pat[id].empty()){off[m]=size;size+=pat[id].size();}}if(scores)val.assign(size,encode(signum*CAP));
 }
 U canon(const int* a,int id)const{auto s=shapes[id];unsigned unused=(1u<<p)-1;U code=0;for(int j=0;j<s.b;j++){int z=a[j];assert(0<=z&&z<p);if(j>=s.ell)z=ctz(unused&group[z]);assert(unused>>z&1);unused^=1u<<z;code|=U(z)<<(4*j);}return code;}
 uint32_t rank(const int*a,int id)const{U z=canon(a,id);auto &v=pat[id];auto it=lower_bound(v.begin(),v.end(),z);assert(it!=v.end()&&*it==z);return uint32_t(it-v.begin());}
 U literal_rank(const vector<int>& queue)const{assert(int(queue.size())==p);array<vector<int>,J> a;int m=0;for(int i=0;i<p;i++){int g=sitegroup[queue[i]];if(g<M){if(g<A)a[g].push_back(i);m+=stride[g];}}int q[J],b=0;for(int g=0;g<A;g++)for(int x:a[g])q[b++]=x;assert(off[m]!=BAD);return off[m]+rank(q,occ[m].shape);}
};
struct Maps{vector<uint32_t> nw,old;};
struct Plan{
 Board *sur,*cur,*next;bool full;vector<Maps> maps;
 Plan(Board&s,Board&c,Board&d,bool f):sur(&s),cur(&c),next(&d),full(f),maps(exts.size()){assert(d.p==s.p+1&&c.p==s.p+int(f));
  for(int a=0;a<s.p;a++)for(int z=0;z<s.p;z++){assert(bool(s.group[a]>>z&1)==bool(d.group[a]>>z&1));if(f)assert(bool(s.group[a]>>z&1)==bool(c.group[a+1]>>(z+1)&1));}
  for(size_t id=0;id<exts.size();id++){auto e=exts[id];auto &v=s.pat[e.s];if(v.empty()||d.pat[e.d].empty()||(f&&c.pat[e.d].empty()))continue;int b=shapes[e.s].b,nb=shapes[e.d].b;auto &m=maps[id];m.nw.resize(v.size());if(f)m.old.resize(v.size());
   for(size_t a=0;a<v.size();a++){int q[J],qq[J];for(int j=0;j<b;j++)q[j]=(v[a]>>(4*j))&15;
    if(e.jn<0){for(int j=0;j<b;j++)qq[j]=q[j];}else for(int j=0;j<nb;j++)qq[j]=j==e.jn?s.p:q[j-(j>e.jn)];m.nw[a]=d.rank(qq,e.d);
    if(f){if(e.jo<0){for(int j=0;j<b;j++)qq[j]=q[j]+1;}else for(int j=0;j<nb;j++)qq[j]=j==e.jo?0:q[j-(j>e.jo)]+1;m.old[a]=c.rank(qq,e.d);}
   }
  }
 }
 void one(int m,const vector<V>&nv,vector<V>&out,vector<I>*raw){U so=sur->off[m];if(so==BAD)return;auto&o=occ[m];int h=sur->p-o.total,k=0;int groupid[J],gap[J],count[J],capacity[J];const Maps*mp[J];const V*in[J];V*outp[J];I*rawp[J];
  for(int g=0;g<=M;g++){int c=g==M?h:o.c[g],l=g==M?G:cap[g];if(c<l){int id=o.ext[g],z=m+(g<M?stride[g]:0);assert(id>=0&&!maps[id].nw.empty()&&next->off[z]!=BAD);groupid[k]=g;capacity[k]=l;count[k]=c;gap[k]=0;mp[k]=&maps[id];in[k]=nv.data()+next->off[z];if(full){assert(cur->off[z]!=BAD&&!mp[k]->old.empty());outp[k]=out.data()+cur->off[z];if(raw)rawp[k]=raw->data()+cur->off[z];}k++;}else if(k)gap[k-1]+=l;}
  assert(k);size_t P=sur->pat[o.shape].size();for(size_t a=0;a<P;a++){I w[J],prev[J],np[J],z=0,v=0;for(int j=0;j<k;j++){w[j]=decode(in[j][mp[j]->nw[a]]);prev[j]=v;np[j]=min(I(0),v-w[j]);z+=(capacity[j]+gap[j])*w[j]+count[j]*np[j];v=w[j];}if(!full){out[so+a]=down(z);if(raw)(*raw)[so+a]=z;continue;}for(int j=0;j<k;j++){I x;if(count[j]+1<capacity[j])x=z+np[j];else{x=z+(capacity[j]+gap[j])*(prev[j]-w[j])-count[j]*np[j];if(j+1<k)x+=count[j+1]*(min(I(0),prev[j]-w[j+1])-np[j+1]);}uint32_t q=mp[j]->old[a];V c=down(x);if(c<outp[j][q])outp[j][q]=c;if(raw)rawp[j][q]=min(rawp[j][q],x);}}
 }
 void apply(const vector<V>&nv,vector<V>&out,vector<I>*raw=nullptr){assert(nv.size()==next->size&&out.size()==cur->size);if(!full){
 #pragma omp parallel for schedule(dynamic,1)
 for(int m=0;m<N;m++)one(m,nv,out,raw);
 }else{
 #pragma omp parallel
 {for(int b=0;b<=sur->p;b++)for(int color=0;color<max(1,M);color++){const auto&list=colored[b][color];
 #pragma omp for schedule(dynamic,1)
 for(size_t j=0;j<list.size();j++)one(list[j],nv,out,raw);}}
 }}

};
vector<vector<unique_ptr<Board>>> board;vector<vector<unique_ptr<Plan>>> plan;int phase=0,blocklen,seed=20;
void prepare(){prepare_occ();board.resize(B);plan.resize(B);int base=(t+B-1)/B*B;for(int r=0;r<B;r++)for(int p=0;p<=t;p++)board[r].emplace_back(new Board(p,base+r-p,r==0));for(int r=0;r<B;r++){int nr=(r+1)%B;for(int p=0;p<t;p++)plan[r].emplace_back(new Plan(*board[r][p],*board[r][p],*board[nr][p+1],false));plan[r].emplace_back(new Plan(*board[r][t-1],*board[r][t],*board[nr][t],true));}}
void step(){int r=(phase+B-1)%B;vector<V>().swap(board[phase][0]->val);for(int p=0;p<=t;p++){auto &q=*plan[r][p];vector<V> out(q.cur->size,SENT);q.apply(q.next->val,out);if(p<t-1)vector<V>().swap(q.next->val);q.cur->val.swap(out);}if(r!=phase)vector<V>().swap(board[phase][t]->val);phase=r;}
void extrema(int&mn,int&mx){mn=CAP+1;mx=-CAP-1;for(auto&p:board[phase]){int a=CAP+1,b=-CAP-1;
 #pragma omp parallel for reduction(min:a) reduction(max:b) schedule(static)
 for(size_t i=0;i<p->val.size();i++){int x=decode(p->val[i]);a=min(a,x);b=max(b,x);}mn=min(mn,a);mx=max(mx,b);}}
void oracle(){mt19937 gen(731);for(auto&bs:board)for(auto&p:bs){p->val.resize(p->size);for(auto&v:p->val)v=encode(signum*(CAP/4+int(gen()%(CAP/2))));}setdiv(n);U cases=0;
 auto check=[&](Plan&p){vector<I> exact(p.cur->size,numeric_limits<I>::max()),raw=exact;vector<V> out(p.cur->size,SENT);vector<int> queue;function<void(unsigned)> rec=[&](unsigned used){if(int(queue.size())!=p.cur->p){for(int x=0;x<n;x++)if(!(used>>x&1)){queue.push_back(x);rec(used|(1u<<x));queue.pop_back();}return;}I val=0;for(int a=0;a<n;a++){int x=a;while(x>=0&&(used>>x&1))x--;if(x<0)continue;vector<int> next=queue;if(p.full)next.erase(next.begin());next.push_back(x);val+=decode(p.next->val[p.next->literal_rank(next)]);}U rank=p.cur->literal_rank(queue);exact[rank]=min(exact[rank],val);cases++;};rec(0);p.apply(p.next->val,out,&raw);for(U i=0;i<p.cur->size;i++)assert(exact[i]!=numeric_limits<I>::max()&&raw[i]==exact[i]&&out[i]==down(exact[i]));};for(auto&ps:plan)for(auto&p:ps)check(*p);printf("ORACLE PASS n=%d t=%d C=%d B=%d G=%d A=%d sign=%d literal=%llu\n",n,t,C,B,G,A,signum,(unsigned long long)cases);}
int fd=-1,oldseed=-1,oldphase=-1;
void io(bool write,void *buf,size_t bytes,U off){char*p=(char*)buf;while(bytes){size_t chunk=min<size_t>(bytes,1u<<28);ssize_t z=write?pwrite(fd,p,chunk,off):pread(fd,p,chunk,off);if(z<0&&errno==EINTR)continue;if(z<=0){perror("snapshot");abort();}p+=z;bytes-=z;off+=z;}}
void save(int h){assert(fd<0);char file[]="/tmp/phasetraj25-XXXXXX";fd=mkstemp(file);assert(fd>=0&&unlink(file)==0);auto&v=board[phase][t]->val;io(true,v.data(),v.size()*sizeof(V),0);assert(fdatasync(fd)==0);posix_fadvise(fd,0,0,POSIX_FADV_DONTNEED);oldseed=h;oldphase=phase;}
void compare(int h){assert(fd>=0&&h==oldseed+blocklen&&phase==oldphase);vector<V> old(1u<<21);Rate rr;auto&v=board[phase][t]->val;for(U i=0;i<v.size();i+=old.size()){size_t k=min<U>(old.size(),v.size()-i);io(false,old.data(),k*sizeof(V),i*sizeof(V));posix_fadvise(fd,i*sizeof(V),k*sizeof(V),POSIX_FADV_DONTNEED);
 #pragma omp parallel
 {Rate local;
 #pragma omp for schedule(static)
 for(size_t j=0;j<k;j++)local.add(decode(v[i+j]),decode(old[j]));
 #pragma omp critical
 rr.merge(local);}}
 assert(rr.have&&close(fd)==0);fd=-1;printf("# block seed=%d len=%d num=%lld den=%lld\n",oldseed,blocklen,(long long)rr.a,(long long)rr.b);fflush(stdout);}
int main(int argc,char**argv){assert(argc>=10);n=atoi(argv[1]);t=atoi(argv[2]);C=atoi(argv[3]);B=atoi(argv[4]);signum=atoi(argv[5]);H=atoi(argv[6]);G=atoi(argv[7]);A=atoi(argv[8]);bool test=string(argv[argc-1])=="oracle";for(int j=9;j<argc-int(test);j++)cap.push_back(atoi(argv[j]));assert(1<=t&&t<=12&&t<n&&n<=30&&0<=C&&C<=A&&A<=int(cap.size())&&1<=B&&B<=6&&abs(signum)==1&&H>=0&&G>=0);for(int i=0;i<A;i++)assert(cap[i]==1);prepare();blocklen=B*((10+B-1)/B);U f=0,s=0;for(auto&bs:board)for(auto&p:bs){s+=p->size;if(p->p==t)f+=p->size;}printf("n=%d t=%d C=%d B=%d G=%d A=%d sign=%d cap=%d full=%llu total=%llu phasetrajectory=2 groups=",n,t,C,B,G,A,signum,CAP,(unsigned long long)f,(unsigned long long)s);for(size_t i=0;i<cap.size();i++)printf("%s%d",i?",":"",cap[i]);puts("");fflush(stdout);if(test){assert(n<=8&&t<=5);oracle();return 0;}for(int h=0;h<=H;h++){int mn,mx;extrema(mn,mx);assert(mn>=-CAP&&mx<=CAP&&(signum>0?mn>0:mx<0));printf("h %d div %d min %d max %d empty %d rate 0/1 approx 0.000000000000\n",h,h?divisor:0,mn,mx,decode(board[phase][0]->val[0]));fflush(stdout);if(fd>=0&&h==oldseed+blocklen)compare(h);if(h>=seed&&(h-seed)%blocklen==0&&h+blocklen<=H)save(h);if(h==H)break;setdiv(max(I(1),(n*I(max(abs(mn),abs(mx)))+CAP-1)/CAP));step();}assert(fd<0);}
