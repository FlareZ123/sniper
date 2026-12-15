// Exhaustive terminal cores with maximal matching, modal multiplicity L,
// and edgeless degree-two neighbourhood. No SAT solver required.
#define main leafcore_main
#include "leafcore14_agent32.cpp"
#undef main
#include <chrono>
#include <numeric>
struct Ptn{int w,un,b,r;vector<int>cols;};
vector<U> allg[9];
void genall(){allg[0]={0};allg[1]={0};const size_t counts[]={1,1,2,4,11,34,156,1044,12346};for(int c=2;c<=8;c++){unordered_set<U> out;for(U p:allg[c-1]){A a=decode(c-1,p);for(unsigned at=0;at<(1u<<(c-1));at++){A g=a;g[c-1]=at;for(unsigned x=at;x;x&=x-1)g[__builtin_ctz(x)]|=1u<<(c-1);out.insert(canonical(c,g));}}allg[c].assign(out.begin(),out.end());sort(allg[c].begin(),allg[c].end());assert(allg[c].size()==counts[c]);}}
int m,L,k,M;int words,Nmask;vector<unsigned> sels;vector<U> good;
const U* ptr(int v,int credit,unsigned adj){return &good[((v*2+credit)*Nmask+adj)*words];}
void prep(){Nmask=1<<m;for(unsigned s=0;s<(1u<<m);s++)if(pc(s)==k)sels.push_back(s);words=(sels.size()+63)/64;good.resize(size_t(m)*2*Nmask*words);for(int v=0;v<m;v++)for(int t=0;t<2;t++)for(unsigned a=0;a<unsigned(Nmask);a++){U* p=&good[((v*2+t)*Nmask+a)*words];for(int j=0;j<(int)sels.size();j++)if((sels[j]>>v&1)||pc(a&sels[j])+t>=2)p[j/64]|=1ull<<(j%64);}}
bool hasdom(const A&a,const array<int,14>&l){U inter[16];for(int z=0;z<words;z++)inter[z]=~0ull;inter[words-1]&=sels.size()%64?((1ull<<(sels.size()%64))-1):~0ull;for(int v=0;v<m;v++)if(l[v]<2){const U* p=ptr(v,l[v],a[v]);U any=0;for(int j=0;j<words;j++)any|=(inter[j]&=p[j]);if(!any)return false;}return true;}
vector<Ptn> patterns(){vector<Ptn>out;int J=2*(M-L+1)-m%2;for(int w=J;w<=M;w++)for(int un=J;un<=w;un++){int prot=w-un;if(prot>L)continue;vector<int>left(w);for(int i=0;i<w;i++)left[i]=i<un?2:1;vector<int>cols;auto rec=[&](auto&&self,int start)->void{int sum=accumulate(left.begin(),left.end(),0);if(!sum){int b=cols.size(),r=m-w-b;if(r<0)return;assert(r<=8);if(m-b<=k)return; // choose every W and C, leaving independent B outside
 if(m==12 && L==2){assert(w==2&&un==2);for(int x:cols)if(pc(x)>1)return;} // common neighbour covers both exceptional vertices with one selected vertex
 out.push_back({w,un,b,r,cols});return;}for(int x=start;x<(1<<w);x++){bool ok=true;for(int i=0;i<w;i++)if((x>>i&1)&&!left[i])ok=false;if(!ok)continue;for(int i=0;i<w;i++)left[i]-=x>>i&1;cols.push_back(x);self(self,x);cols.pop_back();for(int i=0;i<w;i++)left[i]+=x>>i&1;}};rec(rec,1);}return out;}
// All C automorphisms, with degree classes as invariant permutation blocks.
using Perm=array<uint8_t,8>;
vector<Perm> auts(int r,const A&a){vector<Perm>out;int order[8],b[9],cc=0;vector<pair<int,int>>s;for(int i=0;i<r;i++)s.push_back({pc(a[i]),i});sort(s.begin(),s.end());for(int i=0;i<r;i++){order[i]=s[i].second;if(!i||s[i].first!=s[i-1].first)b[cc++]=i;}b[cc]=r;int q[8];for(int i=0;i<r;i++)q[i]=order[i];auto go=[&](auto&&self,int c)->void{if(c==cc){Perm p{};for(int i=0;i<r;i++)p[order[i]]=q[i];for(int i=0;i<r;i++)for(int j=i+1;j<r;j++)if(((a[i]>>j)^(a[p[i]]>>p[j]))&1)return;out.push_back(p);return;}int l=b[c],h=b[c+1];do{self(self,c+1);}while(next_permutation(q+l,q+h));};go(go,0);assert(!out.empty());return out;}
unsigned image(unsigned x,const Perm&p){unsigned y=0;for(;x;x&=x-1)y|=1u<<p[__builtin_ctz(x)];return y;}
struct InStats{U Cgraphs=0,nodes=0,modeprune=0,domprune=0,full=0,alloc=0,fail=0;};
// Earliest-deadline filling of degree slots, gives a lower bound on leaf
// credits needed even if every degree in the independent intervals were possible.
int minleaf(int w,const int*lo,const int*hi){bool done[14]={};int total=0,left=m-w;for(int d=3;d<m+L;d++)for(int t=0;t<M;t++){int best=-1;for(int i=w;i<m;i++)if(!done[i]&&max(3,lo[i])<=d&&(best<0||hi[i]<hi[best]))best=i;if(best<0)break;done[best]=true;left--;total+=max(0,d-hi[best]);}return left?99:total;}
void test(const Ptn&p,U cm,InStats&st){st.Cgraphs++;int w=p.w,b=p.b,r=p.r,C=w+b;A local=decode(r,cm),a{};array<int,14>credit{};int remL=L-(w-p.un);for(int i=p.un;i<w;i++)credit[i]=1;for(int j=0;j<b;j++)for(int i=0;i<w;i++)if(p.cols[j]>>i&1){a[i]|=1u<<(w+j);a[w+j]|=1u<<i;}for(int i=0;i<r;i++)a[C+i]=local[i]<<C;
 auto autos=auts(r,local);vector<int>initial(autos.size());iota(initial.begin(),initial.end(),0);vector<unsigned>prev(b);
 auto visit=[&](auto&&self,int j,const vector<int>&group)->void{st.nodes++;int lo[14]={},hi[14]={};array<int,14>base=credit;for(int v=w;v<m;v++){lo[v]=pc(a[v]);hi[v]=lo[v]+(v<C?(v>=w+j?r:0):b-j);base[v]=max(0,3-hi[v]);if(hi[v]==0){st.modeprune++;return;}}
  if(minleaf(w,lo,hi)>remL){st.modeprune++;return;}if(hasdom(a,base)){st.domprune++;return;}
  if(j==b){st.full++;unsigned seen=1,full=(1u<<m)-1;for(;;){unsigned old=seen;for(unsigned x=seen;x;x&=x-1)seen|=a[__builtin_ctz(x)];if(seen==old)break;}if(seen!=full)return;int budget=remL;for(int v=w;v<m;v++)budget-=base[v];if(budget<0)return;int hist[15]={};auto l=base;
   auto leaves=[&](auto&&self2,int v,int budget)->void{if(v==m){if(budget)return;st.alloc++;if(hasdom(a,l))return;st.fail++;cout<<"WITNESS m="<<m<<" L="<<L<<" M="<<M<<" adj=";for(int z=0;z<m;z++)cout<<a[z]<<",";cout<<" leaves=";for(int z=0;z<m;z++)cout<<l[z]<<",";cout<<endl;return;}for(int t=0;t<=budget;t++){int d=pc(a[v])+base[v]+t;if(d>=m+L||hist[d]>=M)continue;l[v]=base[v]+t;hist[d]++;self2(self2,v+1,budget-t);hist[d]--;}};leaves(leaves,w,budget);return;}
  int v=w+j;unsigned minrow=(j&&p.cols[j]==p.cols[j-1])?prev[j-1]:0;for(unsigned row=minrow;row<(1u<<r);row++){if(lo[v]+pc(row)+remL<3)continue;bool minimal=true;vector<int>stab;for(int id:group){unsigned im=image(row,autos[id]);if(im<row){minimal=false;break;}if(im==row)stab.push_back(id);}if(!minimal)continue;prev[j]=row;a[v]|=row<<C;for(unsigned x=row;x;x&=x-1)a[C+__builtin_ctz(x)]|=1u<<v;self(self,j+1,stab);a[v]^=row<<C;for(unsigned x=row;x;x&=x-1)a[C+__builtin_ctz(x)]^=1u<<v;if(st.fail)return;}
 };visit(visit,0,initial);
}
int main(int argc,char**argv){m=stoi(argv[1]);L=stoi(argv[2]);M=stoi(argv[3]);k=m/2+M-L;int shard=argc>4?stoi(argv[4]):0,ns=argc>5?stoi(argv[5]):1;assert(ns>0&&shard>=0&&shard<ns);genall();auto ps=patterns();cout<<"m="<<m<<" L="<<L<<" M="<<M<<" patterns="<<ps.size()<<" shard="<<shard<<"/"<<ns<<endl;prep();for(int j=0;j<(int)ps.size();j++){auto&p=ps[j];InStats st;size_t lo=allg[p.r].size()*shard/ns,hi=allg[p.r].size()*(shard+1)/ns;for(size_t z=lo;z<hi;z++){test(p,allg[p.r][z],st);if(st.fail)return 1;}cout<<"pattern="<<j<<" w="<<p.w<<" un="<<p.un<<" b="<<p.b<<" r="<<p.r<<" Cgraphs="<<st.Cgraphs<<" nodes="<<st.nodes<<" modeprune="<<st.modeprune<<" domprune="<<st.domprune<<" full="<<st.full<<" alloc="<<st.alloc<<" fail="<<st.fail<<endl;}}
