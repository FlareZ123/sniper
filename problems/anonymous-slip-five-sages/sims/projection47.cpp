// Enumerate exact omitted-color supports for selected high-zero profiles.
#define main pack30_main
#include "pack30.cpp"
#undef main
using H=array<int,6>;
const U allv=(U(1)<<100)-1;
U bipartitions(U extra){U left=extra,dp=1;while(left){U a=U(1)<<lo(left),b=0,front=a;left&=~a;while(front){int s=lo(front);front&=front-1;U nn=bad[s]&extra&~(U(1)<<s);U own=(a>>s&1)?a:b;if(nn&own)return 0;U add=nn&left;left&=~add;front|=add;if(a>>s&1)b|=add;else a|=add;}dp=(dp<<pc(a))|(dp<<pc(b));}return dp;}
// Exact DSATUR decision (not a heuristic verdict), with color symmetry.
uint64_t triNodes=0;
bool tricolor(U rest,array<U,3> cls,int used=0){triNodes++;if(!rest)return true;int best=-1,mask=0,sat=-1,deg=-1;for(U x=rest;x;x&=x-1){int s=lo(x),m=0;for(int c=0;c<used;c++)if(bad[s]&cls[c])m|=1<<c;int a=__builtin_popcount((unsigned)m),d=pc(bad[s]&rest);if(a==3)return false;if(a>sat||(a==sat&&d>deg)){best=s;mask=m;sat=a;deg=d;}}U bit=U(1)<<best;for(int c=0;c<min(used+1,3);c++)if(!(mask>>c&1)){cls[c]|=bit;if(tricolor(rest^bit,cls,max(used,c+1)))return true;cls[c]^=bit;}return false;}
#include <sstream>
#include <unordered_map>
using A=array<int,3>;using ull=unsigned long long;
vector<A>T;
struct Query{int id,k,z,d,c,idx;A m;array<int,11>S,N;H hist{};bool hit=false;ull spec=0,local=0,block=0,moment=0;};
vector<Query> Q;
map<pair<int,H>,vector<int>> byhist;
int effZ,K,Z,dm;
U pack,covered,extra;
vector<int> holes;
array<int,120> counts{};
H hist{};
ull nodes47=0,orbits47=0,pruned47=0,hit47=0,local47=0,block47=0,moment47=0,tailprunes=0;
// Exact bitset of scalar-spectrum targets compatible with the partial support.
constexpr int MAXWORDS=128;
using Mask=array<ull,MAXWORDS>;
int words;Mask fullMask,upper[6][121],lower[6][121],mind[101],maxd[101];
array<int,120> fixedCounts{};H fixedHist{};
void init_masks(){int i=0;for(auto&[key,ids]:byhist){int w=i/64,b=i%64;assert(w<MAXWORDS);ull bit=1ull<<b;fullMask[w]|=bit;int d=key.first;for(int x=0;x<=100;x++){if(d>=x)mind[x][w]|=bit;if(d<=x)maxd[x][w]|=bit;}int tail=0;for(int j=5;j>=1;j--){tail+=key.second[j];for(int x=0;x<=120;x++){if(tail<=x)upper[j][x][w]|=bit;if(tail>=x)lower[j][x][w]|=bit;}}i++;}words=(i+63)/64;}
bool viable(Mask&mask,int depth,int rem){int u=0,l=0;for(int w=0;w<words;w++)mask[w]&=mind[depth][w]&maxd[depth+rem][w];for(int j=5;j>=1;j--){u+=hist[j];l+=fixedHist[j];for(int w=0;w<words;w++)mask[w]&=upper[j][u][w]&lower[j][l][w];}for(int w=0;w<words;w++)if(mask[w])return true;return false;}
void fix_view(int v,int d){for(U x=rows[v];x;x&=x-1){int s=lo(x),old=fixedCounts[s];fixedHist[old]--;fixedCounts[s]+=d;fixedHist[old+d]++;}}
FILE* surv=nullptr;
array<array<int,6>,100> freq{};
array<int,100> dom{};
// Every possible color b at a view has enough available and mandatory
// type slots for each omitted-color count. If the view is covered, its
// unique anchor seat consumes precisely one zero-count slot.
bool local_palette(const Query&q,U cviews){int c=q.c,b=(c+1)%3,a=(c+2)%3;int allowed[3][6]={},mandatory[3][6]={};bool anchorMust[3]={};const auto&t=T[q.S[q.idx]];for(int i=0;i<11;i++){auto u=T[q.S[i]];for(int j=0;j<3;j++)if(u[j]){if(i!=q.idx){allowed[j][u[c]]++;mandatory[j][u[c]]+=u[j]*q.N[i]==q.m[j];}else anchorMust[j]=u[j]*q.N[i]==q.m[j];}}
 for(int v=0;v<100;v++){int z=(covered>>v)&1;bool cv=(cviews>>v)&1;int opts=0;for(int j=0;j<3;j++)if(cv==(j==c)){if(z&&!t[j])continue;if(!z&&anchorMust[j])continue;bool ok=true;for(int h=0;h<=5;h++){int f=freq[v][h]-(z&&h==0);if(f>allowed[j][h]||f<mandatory[j][h]){ok=false;break;}}if(ok)opts|=1<<j;}if(!opts)return false;dom[v]=opts;}
 return true;
}
// Blockwise b-color choice: exact count in each anchor row and in all
// holes outside the omitted-color support. Check all 31 independent
// indicator weights of scalar-count categories (complements redundant).
struct Block{vector<int> fixed,free;int need;};
bool build_blocks(const Query&q,U cviews,vector<Block>&blocks){int c=q.c,b=(c+1)%3;int a=(c+2)%3;int quota=T[q.S[q.idx]][b];auto add=[&](U vv,int n){Block B;for(U x=vv;x;x&=x-1){int v=lo(x);if(dom[v]==(1<<b))B.fixed.push_back(v);else if(dom[v]&(1<<b))B.free.push_back(v);}B.need=n-(int)B.fixed.size();if(B.need<0||B.need>(int)B.free.size())return false;blocks.push_back(move(B));return true;};for(U s=pack;s;s&=s-1)if(!add(view[lo(s)],quota))return false;return add(allv&~covered&~cviews,q.m[b]-K*quota);}
bool moments(const Query&q,const vector<Block>&blocks){int c=q.c,b=(c+1)%3;H target{};for(int i=0;i<11;i++)target[T[q.S[i]][c]]+=T[q.S[i]][b]*q.N[i];for(int mask=1;mask<32;mask++){int t=0;for(int j=0;j<6;j++)if(mask>>j&1)t+=target[j];int l=0,u=0;for(auto&B:blocks){auto score=[&](int v){int x=0;for(int j=0;j<6;j++)if(mask>>j&1)x+=freq[v][j];return x;};for(int v:B.fixed){int x=score(v);l+=x;u+=x;}vector<int> w;for(int v:B.free)w.push_back(score(v));sort(w.begin(),w.end());for(int i=0;i<B.need;i++){l+=w[i];u+=w[w.size()-1-i];}}if(t<l||t>u)return false;}return true;}
// At fixed support, record every query surviving all necessary tests.
void evaluate(int d,U cviews){auto it=byhist.find({d,hist});if(it==byhist.end())return;
 for(int v=0;v<100;v++){freq[v]={};for(U s=rows[v];s;s&=s-1)freq[v][counts[lo(s)]]++;}
 for(int i:it->second){auto&q=Q[i];q.spec++;hit47++;if(!local_palette(q,cviews))continue;q.local++;local47++;vector<Block> B;if(!build_blocks(q,cviews,B))continue;q.block++;block47++;if(!moments(q,B))continue;q.moment++;moment47++;q.hit=true;if(surv){fprintf(surv,"%d %llu %llu %llu %llu\n",q.id,(ull)(pack>>64),(ull)pack,(ull)(cviews>>64),(ull)cviews);}}
}
// Extra-graph property is hereditary under vertex deletion and hence a
// monotone prune as holes are removed. Check maximum zero-star size as well.
bool closure_ok(U e,int z){if(z==1)return !e;if(z==2){for(U x=e;x;x&=x-1){int s=lo(x);if(bad[s]&e&~(U(1)<<s))return false;}return true;}if(z==3)return bipartitions(e)!=0;if(z==4){for(U x=e;x;x&=x-1){int s=lo(x);for(U v=view[s];v;v&=v-1)if(pc(rows[lo(v)]&e)>3)return false;}return tricolor(e,{});}return true;}
// Each subset of deleted holes appears once, in increasing-index order.
// Tail-dominance of any potential target at current depth is necessary.
bool future(int d,int left){for(auto&[key,ids]:byhist){int r=key.first;if(r<d||r>d+left)continue;int a=0,b=0;bool ok=true;for(int j=5;j>=1;j--){a+=hist[j];b+=key.second[j];if(a<b){ok=false;break;}if(j>r-d){int q=0;for(int i=j-(r-d);i<=5;i++)q+=key.second[i];if(a>q){ok=false;break;}}}if(ok)return true;}return false;}
void deldfs(int begin,int depth,U cviews,U e,Mask viableMask){nodes47++;evaluate(depth,cviews);if(depth==dm)return;
 int i=begin;
 for(;i<(int)holes.size();i++){int v=holes[i];U ne=e;for(U x=rows[v];x;x&=x-1){int s=lo(x),old=counts[s]--;hist[old]--;hist[old-1]++;if(old==1){assert(!(pack>>s&1));ne|=U(1)<<s;}}
 Mask child=viableMask;
 if(!viable(child,depth+1,holes.size()-i-1))tailprunes++;
 else if(ne==e||closure_ok(ne,Z)){deldfs(i+1,depth+1,cviews&~(U(1)<<v),ne,child);}else pruned47++;
 for(U x=rows[v];x;x&=x-1){int s=lo(x),old=counts[s]++;hist[old]--;hist[old+1]++;}
 // This hole is retained in every later sibling.
 fix_view(v,1);
 }
 for(int j=begin;j<i;j++)fix_view(holes[j],-1);
}
int main(int argc,char**argv){assert(argc==7);K=atoi(argv[1]);Z=atoi(argv[2]);dm=atoi(argv[3]);for(int a=0;a<6;a++)for(int b=0;b<6-a;b++)T.push_back({a,b,5-a-b});setup();ifstream qf(argv[4]);assert(qf);Query q;while(qf>>q.id>>q.k>>q.z>>q.d>>q.c>>q.idx){for(int&i:q.m)qf>>i;for(int&i:q.S)qf>>i;for(int&i:q.N)qf>>i;assert(qf);if(q.k!=K||q.z!=Z||q.d>dm)continue;q.hist={};for(int i=0;i<11;i++)q.hist[T[q.S[i]][q.c]]+=q.N[i];byhist[{q.d,q.hist}].push_back(Q.size());Q.push_back(q);}assert(qf.eof());init_masks();ifstream pf(argv[5]);assert(pf);surv=fopen(argv[6],"w");assert(surv);int s;ull total=0;
 while(pf>>s){pack=U(1)<<s;for(int i=1;i<K;i++){pf>>s;assert(pf);pack|=U(1)<<s;}assert(pc(pack)==K);total++;covered=0;for(U p=pack;p;p&=p-1)covered|=view[lo(p)];assert(pc(covered)==5*K);U cv=allv&~covered;holes.clear();for(U x=cv;x;x&=x-1)holes.push_back(lo(x));hist={};extra=0;for(int j=0;j<120;j++){int h=pc(view[j]&cv);counts[j]=h;hist[h]++;if(!h&&!(pack>>j&1))extra|=U(1)<<j;}if(!closure_ok(extra,Z))continue;if(!future(0,dm))continue;fixedCounts={};fixedHist={};fixedHist[0]=120;Mask mask=fullMask;if(!viable(mask,0,holes.size()))continue;orbits47++;deldfs(0,0,cv,extra,mask);
 }
 assert(pf.eof());fclose(surv);ull spec=0,local=0,block=0,mom=0;for(auto&q:Q){spec+=q.spec>0;local+=q.local>0;block+=q.block>0;mom+=q.moment>0;}
 cout<<"k="<<K<<" z="<<Z<<" maxd="<<dm<<" profiles="<<Q.size()<<" distinct_spectra="<<byhist.size()<<" total_orbits="<<total<<" used_orbits="<<orbits47<<" nodes="<<nodes47<<" monotone_prunes="<<pruned47<<" tail_prunes="<<tailprunes<<"\n";
 cout<<"profile_survival spectrum="<<spec<<" palette="<<local<<" block="<<block<<" moments="<<mom<<"\n";
 cout<<"pair_survival spectrum="<<hit47<<" palette="<<local47<<" block="<<block47<<" moments="<<moment47<<"\n";
 for(int d=0;d<=dm;d++){ull n=0,s=0,l=0,b=0,m=0;for(auto&q:Q)if(q.d==d){n++;s+=q.spec>0;l+=q.local>0;b+=q.block>0;m+=q.moment>0;}if(n)cout<<"d="<<d<<" profiles="<<n<<" spectrum="<<s<<" palette="<<l<<" block="<<b<<" moments="<<m<<"\n";}
}
