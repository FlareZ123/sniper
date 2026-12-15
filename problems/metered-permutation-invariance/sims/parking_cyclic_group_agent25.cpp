// Agent25: exact in-place cyclic-age grouped transfer, block-rate witnesses.
// A91 whole-row formula; physical age rotation eliminates the second full array.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <functional>
#include <limits>
#include <numeric>
#include <random>
#include <string>
#include <vector>
#include <omp.h>
#include <unistd.h>
#include <fcntl.h>
#include <cerrno>
using namespace std;
using U=uint64_t;using I=int64_t;using V=uint16_t;
constexpr int J=24,Q=6553,BS=6,E=9,CAP=(2*Q-1)<<(BS+E),CODES=(E+1)*Q,SENT=65535;
int n,t,sgn,H,seed,G,N,base,divisor;U magic,offset;int cap[J],stride[J],start[J],rot[J],newrot[J],mag[CODES];
vector<array<uint8_t,J>> rem;vector<unsigned> masks;vector<vector<U>> ways;vector<vector<V>> f;
vector<int> sitegroup;
inline V encode(I x){assert(sgn*x>0&&sgn*x<=CAP);unsigned m=sgn*x;assert(m>=unsigned(Q<<BS));int e=0;while(e<E&&m>=unsigned(Q<<(BS+e+1)))e++;unsigned step=1u<<(BS+e),a=(m+(sgn<0?step-1:0))>>(BS+e),c=e*Q+a-Q;assert(c<CODES);return c;}
inline I decode(V c){assert(c<CODES);return sgn*I(mag[c]);}
void setdiv(int d){divisor=d;offset=U(CAP)*d;magic=d>1?UINT64_MAX/d+1:0;assert(2*(__uint128_t)CAP*d*d<(__uint128_t(1)<<64));}
inline V down(I z){I zz=z+I(offset);assert(zz>=0);U q=divisor>1?U((__uint128_t(zz)*magic)>>64):zz;I r=I(q)-CAP;assert(-CAP<=r&&r<=CAP);return encode(r);}
struct Task{int k,s;U off;array<int,3> digits;};vector<vector<Task>> tasks;
U rankprefix(int len,int s,const int* digits,int k){U rank=0;for(int d=0;d<k;d++){int j=digits[d];assert(rem[s][j]);for(unsigned z=masks[s]&((1u<<j)-1);z;z&=z-1){int h=__builtin_ctz(z);rank+=ways[len-d-1][s-stride[h]];}s-=stride[j];}return rank;}
void make_tasks(int p,int depth,int s,Task q,U&off){if(q.k==depth){q.s=s;q.off=off;off+=ways[p-depth][s];tasks[p].push_back(q);return;}for(unsigned m=masks[s];m;m&=m-1){int j=__builtin_ctz(m);q.digits[q.k++]=j;make_tasks(p,depth,s-stride[j],q,off);q.k--;}}
void prepare(){N=1;int pos=0;for(int j=0;j<G;j++){assert(cap[j]>0&&N<=10000000/(cap[j]+1));stride[j]=N;N*=cap[j]+1;start[j]=pos;pos+=cap[j];for(int k=0;k<cap[j];k++)sitegroup.push_back(j);}assert(pos==n);base=N-1;
 for(int c=0;c<CODES;c++)mag[c]=(Q+c%Q)<<(BS+c/Q);
 rem.resize(N);masks.assign(N,0);for(int s=0;s<N;s++)for(int j=0;j<G;j++){rem[s][j]=s/stride[j]%(cap[j]+1);if(rem[s][j])masks[s]|=1u<<j;}
 ways.assign(t+1,vector<U>(N,0));for(int s=0;s<N;s++)ways[0][s]=1;for(int p=1;p<=t;p++)for(int s=0;s<N;s++)for(unsigned m=masks[s];m;m&=m-1){int j=__builtin_ctz(m);assert(ways[p][s]<=UINT64_MAX-ways[p-1][s-stride[j]]);ways[p][s]+=ways[p-1][s-stride[j]];}
 tasks.resize(t);for(int p=0;p<t;p++){U off=0;make_tasks(p,min(3,p),base,Task{},off);assert(off==ways[p][base]);}
 f.resize(t+1);for(int p=0;p<=t;p++)f[p].assign(ways[p][base],CODES-1);
}
struct Row{int k=0,j[J],c[J],gap[J];I w[J],prev[J],np[J],sum=0;};
inline Row row(int s,const V* a,const U* cur){Row r;I v=0;for(unsigned m=masks[s];m;m&=m-1){int j=__builtin_ctz(m),h=r.k++;r.j[h]=j;r.c[h]=cap[j]-rem[s][j];r.w[h]=decode(a[cur[j]]);r.prev[h]=v;r.np[h]=min(I(0),v-r.w[h]);r.sum+=cap[j]*r.w[h]+r.c[h]*r.np[h];if(h){r.gap[h-1]=start[j]-start[r.j[h-1]]-cap[r.j[h-1]];r.sum+=r.gap[h-1]*v;}v=r.w[h];}assert(r.k);int h=r.k-1;r.gap[h]=n-start[r.j[h]]-cap[r.j[h]];r.sum+=r.gap[h]*v;return r;}
inline I withold(const Row&r,int h){int j=r.j[h];if(r.c[h]+1<cap[j])return r.sum+r.np[h];I delta=(cap[j]+r.gap[h])*(r.prev[h]-r.w[h])-r.c[h]*r.np[h];if(h+1<r.k)delta+=r.c[h+1]*(min(I(0),r.prev[h]-r.w[h+1])-r.np[h+1]);return r.sum+delta;}
struct Range{int mn=CODES,mx=-1;void add(V c){mn=min(mn,int(c));mx=max(mx,int(c));}void merge(Range x){mn=min(mn,x.mn);mx=max(mx,x.mx);}};
struct Worker{int p,slot;bool full;V*next,*out;Range range;
 Worker(int p_,int slot_):p(p_),slot(slot_),full(p==t-1),next(f[p+1].data()),out(f[p].data()){}
 inline void leaf(int s,U&off,U*cur){Row r=row(s,next,cur);V c=down(r.sum);out[off++]=c;range.add(c);for(int i=0;i<r.k;i++){int j=r.j[i];if(full){V d=down(withold(r,i));next[cur[j]]=d;range.add(d);}cur[j]++;}}
 void suffix(int left,int s,U&off,U*cur){if(left==0){leaf(s,off,cur);return;}for(unsigned m=masks[s];m;m&=m-1){int j=__builtin_ctz(m);suffix(left-1,s-stride[j],off,cur);}}
 void fiberblock(int d,int s,U&off,U fullrank){U cur[J]{},lim[J]{};U r=fullrank;for(unsigned m=masks[s];m;m&=m-1){int j=__builtin_ctz(m);cur[j]=r;r+=ways[p-d][s-stride[j]];lim[j]=r;}assert(r==fullrank+ways[p+1-d][s]);U old=off;suffix(p-d,s,off,cur);assert(off==old+ways[p-d][s]);for(int j=0;j<G;j++)assert(cur[j]==lim[j]);}
 void prefix(int d,int s,U&off,U fullrank){if(d==slot){fiberblock(d,s,off,fullrank);return;}for(unsigned m=masks[s];m;m&=m-1){int j=__builtin_ctz(m);prefix(d+1,s-stride[j],off,fullrank);fullrank+=ways[p-d][s-stride[j]];}}
 void task(const Task&q){U off=q.off;if(slot>=q.k){U fullrank=rankprefix(p+1,base,q.digits.data(),q.k);prefix(q.k,q.s,off,fullrank);}else{U cur[J]{},lim[J]{};int digits[4];for(int i=0;i<q.k+1;i++)if(i!=slot)digits[i]=q.digits[i-(i>slot)];for(unsigned m=masks[q.s];m;m&=m-1){int j=__builtin_ctz(m);digits[slot]=j;cur[j]=rankprefix(p+1,base,digits,q.k+1);lim[j]=cur[j]+ways[p-q.k][q.s-stride[j]];}suffix(p-q.k,q.s,off,cur);for(int j=0;j<G;j++)assert(cur[j]==lim[j]);}assert(off==q.off+ways[p-q.k][q.s]);}
};
Range step(){Range all;for(int p=0;p<t;p++){int slot=(rot[p+1]+p)%(p+1);newrot[p]=rot[p+1]?rot[p+1]-1:0;if(p==t-1)newrot[t]=slot;
 #pragma omp parallel
 {Worker w(p,slot);
 #pragma omp for schedule(dynamic,1)
 for(size_t j=0;j<tasks[p].size();j++)w.task(tasks[p][j]);
 #pragma omp critical
 all.merge(w.range);}}
 for(int p=0;p<=t;p++)rot[p]=newrot[p];assert(all.mn>=0&&all.mx<CODES);return all;}
U literalrank(const vector<int>&q,int r){int p=q.size(),digits[J];for(int j=0;j<p;j++)digits[(r+j)%p]=sitegroup[q[j]];return rankprefix(p,base,digits,p);}
void oracle(){assert(n<=8&&t<=5);mt19937 rng(872);U cases=0;for(int h=0;h<2*t+3;h++){for(auto&v:f)for(auto&c:v)c=encode(sgn*(CAP/3+int(rng()%(CAP/3))));setdiv(n);int target[J]{};for(int p=0;p<t;p++)target[p]=rot[p+1]?rot[p+1]-1:0;target[t]=(rot[t]+t-1)%t;
 vector<vector<I>> expected(t+1);for(int p=0;p<=t;p++){expected[p].assign(f[p].size(),numeric_limits<I>::max());vector<int> q;function<void(unsigned)> visit=[&](unsigned used){if(int(q.size())<p){for(int x=0;x<n;x++)if(!(used>>x&1)){q.push_back(x);visit(used|(1u<<x));q.pop_back();}return;}I value=0;for(int a=0;a<n;a++){int x=a;while(x>=0&&(used>>x&1))x--;if(x<0)continue;auto next=q;if(p==t)next.erase(next.begin());next.push_back(x);int k=next.size();value+=decode(f[k][literalrank(next,rot[k])]);}U z=literalrank(q,target[p]);expected[p][z]=min(expected[p][z],value);cases++;};visit(0);}
 Range r=step();int mn=CODES,mx=-1;for(int p=0;p<=t;p++){assert(rot[p]==target[p]);for(size_t z=0;z<f[p].size();z++){assert(expected[p][z]!=numeric_limits<I>::max()&&f[p][z]==down(expected[p][z]));mn=min(mn,int(f[p][z]));mx=max(mx,int(f[p][z]));}}assert(mn==r.mn&&mx==r.mx);}
 printf("ORACLE PASS n=%d t=%d sign=%d literal=%llu\n",n,t,sgn,(unsigned long long)cases);}
int fd=-1,oldseed=-1,oldrot=-1;
void io(bool write,void *buf,size_t bytes,U off){char*p=(char*)buf;while(bytes){size_t chunk=min<size_t>(bytes,1u<<28);ssize_t z=write?pwrite(fd,p,chunk,off):pread(fd,p,chunk,off);if(z<0&&errno==EINTR)continue;if(z<=0){perror("snapshot");abort();}p+=z;bytes-=z;off+=z;}}
void save(int h){assert(fd<0);char file[]="/tmp/cyclic25-XXXXXX";fd=mkstemp(file);assert(fd>=0&&unlink(file)==0);io(true,f[t].data(),f[t].size()*sizeof(V),0);assert(fdatasync(fd)==0);posix_fadvise(fd,0,0,POSIX_FADV_DONTNEED);oldseed=h;oldrot=rot[t];}
struct Ratio{U a=0,b=1;bool have=false;void add(U x,U y){assert(x&&y);if(!have||(sgn>0?x*b<a*y:x*b>a*y)){a=x;b=y;have=true;}}void merge(Ratio r){if(r.have)add(r.a,r.b);}};
void compare(int h){assert(fd>=0&&h==oldseed+t&&rot[t]==oldrot);vector<V> old(1u<<21);Ratio rr;for(U i=0;i<f[t].size();i+=old.size()){size_t k=min<U>(old.size(),f[t].size()-i);io(false,old.data(),k*sizeof(V),i*sizeof(V));posix_fadvise(fd,i*sizeof(V),k*sizeof(V),POSIX_FADV_DONTNEED);
 #pragma omp parallel
 {Ratio local;
 #pragma omp for schedule(static)
 for(size_t j=0;j<k;j++){assert(f[t][i+j]<CODES&&old[j]<CODES);local.add(mag[f[t][i+j]],mag[old[j]]);}
 #pragma omp critical
 rr.merge(local);}}
 assert(rr.have&&close(fd)==0);fd=-1;printf("# block seed=%d len=%d num=%llu den=%llu\n",oldseed,t,(unsigned long long)rr.a,(unsigned long long)rr.b);fflush(stdout);}
int main(int argc,char**argv){assert(argc>=7);n=atoi(argv[1]);t=atoi(argv[2]);sgn=atoi(argv[3]);H=atoi(argv[4]);seed=atoi(argv[5]);bool test=string(argv[argc-1])=="oracle";G=argc-6-int(test);assert(1<=G&&G<=J&&1<=t&&t<=12&&t<n&&n<=30&&abs(sgn)==1&&H>=0&&seed>=0);for(int j=0;j<G;j++)cap[j]=atoi(argv[j+6]);prepare();U total=0;for(auto&v:f)total+=v.size();printf("n=%d t=%d sign=%d cap=%d full=%llu total=%llu cyclicgroup=1 groups=",n,t,sgn,CAP,(unsigned long long)f[t].size(),(unsigned long long)total);for(int j=0;j<G;j++)printf("%s%d",j?",":"",cap[j]);puts("");fflush(stdout);if(test){oracle();return 0;}Range r{CODES-1,CODES-1};for(int h=0;h<=H;h++){int mn=sgn>0?mag[r.mn]:-mag[r.mx],mx=sgn>0?mag[r.mx]:-mag[r.mn];printf("h %d div %d min %d max %d empty %lld rate 0/1 approx 0.000000000000\n",h,h?divisor:0,mn,mx,(long long)decode(f[0][0]));fflush(stdout);if(fd>=0&&h==oldseed+t)compare(h);if(h>=seed&&(h-seed)%t==0&&h+t<=H)save(h);if(h==H)break;setdiv(max(I(1),(n*I(mag[r.mx])+CAP-1)/CAP));r=step();}assert(fd<0);}
