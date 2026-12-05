#!/usr/bin/env python3
"""Generalize the four-mark exact checker. Inputs are its pinned sibling sources."""
import pathlib,sys
src=pathlib.Path(sys.argv[1]) if len(sys.argv)>1 else pathlib.Path('..')
out=pathlib.Path(sys.argv[2]) if len(sys.argv)>2 else pathlib.Path('.')
def source(short,repo):
 p=src/short
 return (p if p.exists() else src/repo).read_text()
s=source('signatures.cpp','rank6-four-signatures-agent49.cpp').replace('constexpr int V=10,K=4,NB=1<<K;', '#ifndef MARKS\n#define MARKS 5\n#endif\nconstexpr int V=10,K=MARKS,NB=1<<K;')
(out/'signatures-k.cpp').write_text(s)
s=source('signature-check.cpp','rank6-four-signature-check-agent49.cpp').replace('constexpr int V=10,K=4,NB=16;', '#ifndef MARKS\n#define MARKS 5\n#endif\nconstexpr int V=10,K=MARKS,NB=1<<K;')
(out/'signature-check-k.cpp').write_text(s)
s=source('census.cpp','rank6-four-census-agent49.cpp')
s=s.replace('constexpr int K=4,B=16,Q=4096,MAX=64,CAP=20,TD=16;', '#ifndef MARKS\n#define MARKS 5\n#endif\nconstexpr int K=MARKS,B=1<<K,Q=4096,MAX=64,CAP=20,TD=16;')
s=s.replace('array<int,K> l{1,1,1,1},u{CAP,CAP,CAP,CAP};int N=0;','array<int,K> l{},u{};int N=0;Box(){l.fill(1);u.fill(CAP);}')
s=s.replace('int sum4(array<int,4> const&a){return a[0]+a[1]+a[2]+a[3];}', 'int sum4(array<int,K> const&a){return accumulate(a.begin(),a.end(),0);}')
s=s.replace('array<int,4>', 'array<int,K>').replace('i<4;i++','i<K;i++')
# Preserve exact weights, but cache repeated pivot/endpoint combinations.
pos=s.index('struct Rows {')
end=s.index('struct Mom {',pos)
s=s[:pos]+r'''// Each row represents a pair of complementary masks, using the representative
// not containing the last coordinate. At fixed total N the other term is at N-s.
struct Rows {array<array<LL,MAX>,B/2> F;};
struct SmallBox {array<int,K> l,u;int r,N;};
struct RangeList {array<int,B/2> lo,hi;};
RangeList ranges(SmallBox const&x){RangeList out;int L=0,U=0;for(int i=0;i<x.r;i++){L+=x.l[i];U+=x.u[i];}int b=1<<(x.r-1);out.lo[0]=out.hi[0]=0;array<int,B/2> a{},c{};for(int m=1;m<b;m++){int i=__builtin_ctz(unsigned(m)),p=m&(m-1);a[m]=a[p]+x.l[i];c[m]=c[p]+x.u[i];out.lo[m]=max(a[m],x.N-U+c[m]);out.hi[m]=min(c[m],x.N-L+a[m]);}return out;}
pair<int,int> coord(SmallBox const&x,int i){int L=0,U=0;for(int j=0;j<x.r;j++){L+=x.l[j];U+=x.u[j];}return {max(x.l[i],x.N-U+x.u[i]),min(x.u[i],x.N-L+x.l[i])};}
struct Entry {uint64_t key=~0ULL;G g;};
G const& cached_weights(int d,int a,int z,int t){static thread_local array<Entry,4096> cache;uint64_t key=uint64_t(d)|(uint64_t(a)<<6)|(uint64_t(z)<<19)|(uint64_t(t)<<32);auto &r=cache[(key*0x9e3779b97f4a7c15ULL)>>52];if(r.key!=key){r.g=weights(d,a,z,t);r.key=key;}return r.g;}
Rows make_rows(Sig const&s,Box const&x,int a,int z,int t){auto &g=cached_weights(s.p+x.N-6,a,z,t);assert(I(g.maxabs)*s.norm<(I(1)<<60));SmallBox y{x.l,x.u,K,x.N};auto r=ranges(y);Rows rows;for(int m=0;m<B/2;m++){int lo=r.lo[m],hi=r.hi[m];auto &f=rows.F[m];fill(f.begin()+lo,f.begin()+hi+1,0);for(int e=0;e<s.v+K;e++){LL c=s.R[m][e],d=s.R[(B-1)^m][e];if(c){auto &w=c>0?g.hi:g.lo;for(int j=lo;j<=hi;j++)f[j]+=c*w[e+j];}if(d){auto &w=d>0?g.hi:g.lo;for(int j=lo;j<=hi;j++)f[j]+=d*w[e+x.N-j];}}}return rows;}
bool simple_support(Rows const&r,SmallBox const&x,RangeList const&rr,Stats&st){int b=1<<(x.r-1);LL ans=0;for(int m=0;m<b;m++)ans+=*max_element(r.F[m].begin()+rr.lo[m],r.F[m].begin()+rr.hi[m]+1);if(ans<0){st.bulk++;return true;}I bound=0;array<LL,K> coeff{};for(int m=0;m<b;m++){auto &f=r.F[m];int a=rr.lo[m],c=rr.hi[m];LL slope=a==c?0:(f[c]-f[a])/(c-a);I best=-(I(1)<<100);for(int j=a;j<=c;j++)best=max(best,I(f[j])-I(slope)*j);bound+=best;for(int q=m;q;q&=q-1)coeff[__builtin_ctz(unsigned(q))]+=slope;}array<int,K> order; iota(order.begin(),order.end(),0);sort(order.begin(),order.begin()+x.r,[&](int i,int j){return coeff[i]>coeff[j];});int rem=x.N-accumulate(x.l.begin(),x.l.begin()+x.r,0);for(int q=0;q<x.r;q++){int i=order[q],take=min(rem,x.u[i]-x.l[i]);rem-=take;bound+=I(coeff[i])*(x.l[i]+take);}assert(rem==0);if(bound<0){st.affine++;return true;}return false;}
// With three coordinates every complementary-mask row is unary. Upper-bound
// the integer join by its exact piecewise-linear concave-hull relaxation.
// Sort hull slopes by rational cross multiplication, then greedily fill the
// remaining total. If this relaxation fails, enumerate the actual join.
struct Segment {LL gain;int length;};
bool triple(Rows const&r,SmallBox const&x,RangeList const&rr,Stats&st){assert(x.r==3);array<int,3> lo,hi;for(int i=0;i<3;i++)tie(lo[i],hi[i])=coord(x,i);array<array<LL,MAX>,3> f;for(int i=0;i<3;i++)for(int j=lo[i];j<=hi[i];j++)f[i][j]=i==2?r.F[3][x.N-j]:r.F[1<<i][j];vector<Segment> seg;I total=r.F[0][0];int rem=x.N;for(int i=0;i<3;i++){total+=f[i][lo[i]];rem-=lo[i];array<int,MAX> hull;int n=0;for(int j=lo[i];j<=hi[i];j++){while(n>=2&&I(f[i][hull[n-1]]-f[i][hull[n-2]])*(j-hull[n-1])<=I(f[i][j]-f[i][hull[n-1]])*(hull[n-1]-hull[n-2]))n--;hull[n++]=j;}for(int j=1;j<n;j++)seg.push_back({f[i][hull[j]]-f[i][hull[j-1]],hull[j]-hull[j-1]});}sort(seg.begin(),seg.end(),[](Segment a,Segment b){return I(a.gain)*b.length>I(b.gain)*a.length;});bool negative=false;for(auto a:seg){if(rem>=a.length){total+=a.gain;rem-=a.length;}else{negative=total*a.length+I(rem)*a.gain<0;rem=-1;break;}}if(rem>=0){assert(rem==0);negative=total<0;}if(negative)return true;st.enumerated++;for(int i=lo[0];i<=hi[0];i++){int l=max(lo[1],x.N-i-hi[2]),u=min(hi[1],x.N-i-lo[2]);for(int j=l;j<=u;j++)if(r.F[0][0]+f[0][i]+f[1][j]+f[2][x.N-i-j]>=0)return false;}return true;}
// Recursively condition on a narrow coordinate. The limit on support nodes is
// only an optimization: exhaustion returns false, triggering safe subdivision.
bool support(Rows const&r,SmallBox const&x,Stats&st,int&budget,bool root=false){if(--budget<0)return false;auto rr=ranges(x);if(simple_support(r,x,rr,st))return true;if(x.r==3)return triple(r,x,rr,st);assert(x.r>3);int i=-1,a=0,b=0;for(int j=0;j<x.r-1;j++){auto [l,u]=coord(x,j);if(i<0||u-l<b-a){i=j;a=l;b=u;}}int bit=1<<i;SmallBox y=x;y.r--;for(int j=i;j<y.r;j++){y.l[j]=x.l[j+1];y.u[j]=x.u[j+1];}Rows child;for(int t=a;t<=b;t++){y.N=x.N-t;auto cr=ranges(y);for(int m=0;m<(1<<(y.r-1));m++){int old=(m&(bit-1))|((m&~(bit-1))<<1);for(int j=cr.lo[m];j<=cr.hi[m];j++)child.F[m][j]=r.F[old][j]+r.F[old|bit][j+t];}if(!support(child,y,st,budget))return false;}return true;}
bool endpoint(Sig const&s,Box const&x,int a,int z,int t,Stats&st){auto r=make_rows(s,x,a,z,t);SmallBox y{x.l,x.u,K,x.N};int budget=4096;bool ok=support(r,y,st,budget,true);if(ok)st.conditional++;return ok;}
'''+s[end:]
start=s.index('LL compositions(int N)')
s=s[:start]+r'''vector<LL> compositions(){vector<LL> dp(56);dp[0]=1;for(int k=0;k<K;k++){vector<LL> next(56);for(int n=0;n<56;n++)for(int j=1;j<=CAP&&j<=n;j++)next[n]+=dp[n-j];dp.swap(next);}return dp;}
int main(int argc,char**argv){assert(argc==4);initpow();ifstream in(argv[1]);int v,p,n;LL markcount;in>>v>>p>>n>>markcount;assert(v>=6&&v<=10&&p==v+5);int begin=atoi(argv[2]),end=min(n,atoi(argv[3]));atomic<bool>failed=false;vector<int> grid{0,2048,2560,2816,3072,3328,3584,3840,3926};auto cnt=compositions();
 // Stream bounded batches rather than loading potentially millions of signatures.
 for(int off=0;off<end;off+=256){int m=min(256,end-off);vector<Sig>S(m);for(auto&s:S)load(s,in,v,p);assert(in);if(off+m<=begin)continue;
 #pragma omp parallel for schedule(dynamic,1)
 for(int k=0;k<m;k++){int id=off+k;if(id<begin||failed)continue;auto&s=S[k];assert(s.id==id);Stats st;LL counts=0;for(int N=K;N<=55-p;N++){if(!cnt[N])continue;Box x;x.N=N;bool ok=true;for(size_t j=1;j<grid.size();j++)if(!certify(s,x,grid[j-1],grid[j],st)){ok=false;break;}if(!ok){failed=true;break;}st.groups++;counts+=cnt[N];}if(failed)continue;
 #pragma omp critical
 {cout<<"PASS "<<v<<' '<<id<<" marks "<<s.multiplicity<<" aut "<<s.aut<<" groups "<<st.groups<<" profiles "<<counts<<" indexed "<<counts*s.multiplicity<<" intervals "<<st.intervals<<" bulk "<<st.bulk<<" affine "<<st.affine<<" conditional "<<st.conditional<<" enum "<<st.enumerated<<" axis "<<st.axis_splits<<" box "<<st.box_splits<<" point "<<st.point<<" pointnodes "<<st.pointnodes<<endl;}}
 if(failed)return 1;}return 0;}
'''
(out/'census-k.cpp').write_text(s)
