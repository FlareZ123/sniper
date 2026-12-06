/* Exact first-three-pencil determinant image table; combines with the complete
   rational fourth-pencil list. No field-element random search required.
   g++ -O3 -march=native -fopenmp -std=c++17 -DPRIME=7 triple_image_agent25.cpp -o ti7
   OMP_NUM_THREADS=4 ./ti7 1469 1493 good7.txt [number of highest-score U classes per fourth] [table file]
   Optional table file is raw native uint64_t, tied to the exact input triple.
   Default search covers all U classes (0); rerun with no cache for independent replay.
   PRIME=5 and input 176 34 good5.txt gives complete quinary classification. */
#define main rational_fourth_unused_main
#include "rational_fourth.cpp"
#undef main
#include <omp.h>
constexpr U N6=qp(6),ROW=(N6+63)/64;constexpr L M6=(1ull<<24)-1;
vector<L> tab;vector<U> sizes;vector<array<int,6>> off;
using Mat=array<L,9>;vector<vector<Mat>> byU;
constexpr int ee[3][2]={{0,1},{0,2},{1,2}};
int a3[3][3]={};vector<pair<int,int>> va;
void emit3(){off.push_back({a3[0][1],a3[1][0],a3[0][2],a3[2][0],a3[1][2],a3[2][1]});}
void vals3(int i){if(i==(int)va.size()){emit3();return;}auto [r,c]=va[i];for(int t=1;t<Q;t++){a3[r][c]=t;vals3(i+1);}}
void gauge3(){for(int z=0;z<64;z++){int parent[]={0,1,2};auto get=[&](int i){while(i!=parent[i])i=parent[i];return i;};memset(a3,0,sizeof(a3));va.clear();for(int e=0;e<3;e++){int s=(z>>(2*e))&3,i=ee[e][0],j=ee[e][1];if(!s)continue;int x=get(i),y=get(j);bool tree=x!=y;if(tree)parent[x]=y;if(s&1){if(tree)a3[i][j]=1;else va.emplace_back(i,j);}if(s&2){if(tree&&!(s&1))a3[j][i]=1;else va.emplace_back(j,i);}}assert(va.size()<=4);vals3(0);}}
// Compile-time raw polynomial codes; defaults to split quadratic pencil.
#ifndef QUAD_LOW
#define QUAD_LOW 1
#endif
#ifndef QUAD_HIGH
#define QUAD_HIGH (Q*Q)
#endif
L P3[3],Q3[3];
void buildDescriptors(L p,L r){auto b=basis({p,r});assert(b.size()==2&&deg(b[1])==3);auto B=basis({pack(QUAD_LOW),pack(QUAD_HIGH)});assert(B.size()==2&&deg(B[1])==2&&gcdp(B[0],B[1])==1);P3[0]=1;Q3[0]=16;P3[1]=B[0];Q3[1]=B[1];P3[2]=b[0];Q3[2]=b[1];assert(deg(P3[2])<3&&lc(Q3[2])==1);gauge3();byU.resize(N6);L prodp=mul(mul(P3[0],P3[1]),P3[2]);
 for(int x=0;x<Q;x++)for(int y=0;y<Q;y++)for(int z=0;z<Q;z++){int d[]={x,y,z};L h[3];for(int i=0;i<3;i++)h[i]=add(Q3[i],sc(P3[i],d[i]));L pr=mul(mul(h[0],h[1]),h[2]);L H[3],D[3];for(int i=0;i<3;i++){int j=(i+1)%3,k=(i+2)%3;H[i]=mul(mul(P3[j],P3[k]),h[i]);D[i]=mul(P3[i],mul(h[j],h[k]));}
 for(auto t:off){int m[3][3]={{0,t[0],t[2]},{t[1],0,t[4]},{t[3],t[5],0}};int pair[3]={t[4]*t[5]%Q,t[2]*t[3]%Q,t[0]*t[1]%Q};int tr=(t[0]*t[4]*t[3]+t[2]*t[5]*t[1])%Q;L U=add(pr,sc(prodp,tr));for(int i=0;i<3;i++)U=sub(U,sc(H[i],pair[i]));assert(deg(U)==6&&lc(U)==1);Mat C{};for(int i=0;i<3;i++){C[3*i+i]=sub(D[i],sc(prodp,pair[i]));for(int j=0;j<3;j++)if(i!=j){int k=3-i-j;C[3*i+j]=sub(sc(prodp,m[i][k]*m[k][j]%Q),sc(H[k],m[i][j]));}}for(L w:C)assert(deg(w)<=5);byU[code(U&M6)].push_back(C);}}
 cerr<<"three-row gauge offdiag="<<off.size()<<" matrices="<<L(off.size())*qp(3)<<" U rows="<<N6<<"\n";}
void markrow(L* row,const Mat&C){for(auto x:ptsc[3]){L v[3]={};for(int i=0;i<3;i++)for(int j=0;j<3;j++)v[i]=add(v[i],sc(C[3*i+j],x[j]));L s[3][Q];for(int i=0;i<3;i++)for(int a=0;a<Q;a++)s[i][a]=sc(v[i],a);for(int a=0;a<Q;a++)for(int b=0;b<Q;b++){L w=add(s[0][a],s[1][b]);for(int c=0;c<Q;c++){U k=code(add(w,s[2][c]));assert(k<N6);row[k>>6]|=1ull<<(k&63);}}}}
inline bool has(U u,U v){return (tab[L(u)*ROW+(v>>6)]>>(v&63))&1;}
void buildTable(const string&file){size_t n=L(N6)*ROW;tab.resize(n);sizes.resize(N6);bool loaded=false;if(!file.empty()){ifstream in(file,ios::binary);if(in){in.read((char*)tab.data(),n*8);assert(in.gcount()==(streamsize)n*8&&in.peek()==EOF);loaded=true;cerr<<"loaded table bytes="<<n*8<<"\n";}}double st=omp_get_wtime();atomic<int> done(0);
 #pragma omp parallel for schedule(dynamic,16)
 for(U u=0;u<N6;u++){L* row=tab.data()+L(u)*ROW;if(!loaded)for(auto &C:byU[u])markrow(row,C);U s=0;for(U i=0;i<ROW;i++)s+=__builtin_popcountll(row[i]);sizes[u]=s;int k=++done;if(k%10000==0){
 #pragma omp critical
 cerr<<"image rows="<<k<<"/"<<N6<<" seconds="<<omp_get_wtime()-st<<"\n";}}
 if(!loaded&&!file.empty()){ofstream out(file,ios::binary);out.write((char*)tab.data(),n*8);assert(out.good());}L total=accumulate(sizes.begin(),sizes.end(),0ull);U empty=count(sizes.begin(),sizes.end(),0),full=count(sizes.begin(),sizes.end(),N6);cerr<<"TABLE marked="<<total<<"/"<<L(N6)*N6<<" empty="<<empty<<" full="<<full<<" min="<<*min_element(sizes.begin(),sizes.end())<<" max="<<*max_element(sizes.begin(),sizes.end())<<" seconds="<<omp_get_wtime()-st<<"\n";byU.clear();byU.shrink_to_fit();}
struct Group{double score;L u;};
vector<Group> groups(L P){int d=deg(P);assert(d>=0&&d<=4&&lc(P)==1);vector<Group> res;res.reserve(qp(4));for(U a=0;a<qp(4);a++){L u=1ull<<24;U b=a;for(int j=0;j<6;j++)if(j!=d&&j!=d+1){u|=L(b%Q)<<(4*j);b/=Q;}assert(!b);double s=0;for(int h=0;h<Q;h++)for(int k=0;k<Q;k++){L UU=add(u,add(sc(P,h),sc(P<<4,k)));U id=code(UU&M6);if(sizes[id]==N6)s=-1e100;else s+=log1p(-double(sizes[id])/N6);}res.push_back({s,u});}sort(res.begin(),res.end(),[](auto&a,auto&b){if(a.score!=b.score)return a.score>b.score;return a.u<b.u;});return res;}
struct Test{U u;L shift;U size;};
atomic<L> winners(0);
bool irr(L f){for(int a=0;a<Q;a++){int z=1;for(int j=10;j>=0;j--)z=(z*a+(f>>(4*j)&15))%Q;if(!z)return false;}L rr[Q];for(int a=0;a<Q;a++)rr[a]=sc(f,(Q-a)%Q);auto mx=[&](L a){return add((a<<4)&((1ull<<44)-1),rr[a>>40]);};auto mm=[&](L a,L b){L r=0;for(int j=10;j>=0;j--){r=mx(r);int s=b>>(4*j)&15;if(s)r=add(r,sc(a,s));}return r;};L a=16,r=1;for(U n=qp(11);n;n>>=1,a=mm(a,a))if(n&1)r=mm(r,a);return r==16;}
U code11(L a){return codeTab[a&65535]+qp(4)*codeTab[(a>>16)&65535]+qp(8)*codeTab[a>>32];}
vector<L> pack6;
L searchGroup(L P,L R,L U0,int b,int fi){vector<Test> t;for(int h=0;h<Q;h++)for(int k=0;k<Q;k++){L H=L(h)|(L(k)<<4);L UU=add(U0,mul(H,P));int bb=(b+Q-k)%Q;L shift=sub(sub(sc(U0,k),mul(H,R)),sc(mul(H,P),bb));assert(deg(shift)<=5);U id=code(UU&M6);t.push_back({id,shift,sizes[id]});}sort(t.begin(),t.end(),[](auto&a,auto&b){return a.size>b.size;});if(t[0].size==N6)return 0;L count=0;const Test& t0=t[0];L* row=tab.data()+L(t0.u)*ROW;for(U wi=0;wi<ROW;wi++){L w=~row[wi];while(w){int s=__builtin_ctzll(w);w&=w-1;U v=(wi<<6)+s;if(v>=N6)continue;L V=sub(pack6[v],t0.shift);bool ok=true;for(int j=1;j<(int)t.size();j++)if(has(t[j].u,code(add(V,t[j].shift)))){ok=false;break;}if(!ok)continue;count++;L VV=add(V,sc(U0,b));L f=add(mul(R,U0),mul(P,VV));assert(deg(f)==11&&lc(f)==1);L low=f&((1ull<<44)-1);bool isirr=irr(low);
 #pragma omp critical
 {cout<<"UNMARKED family="<<fi<<" P="<<code(P)<<" R="<<code(R)<<" U0="<<code(U0)<<" V="<<code(VV)<<" f="<<code11(low)<<" irreducible="<<isirr<<endl;if(isirr)winners++;}}}return count;}
#ifndef AGENT25_TRIPLE_IMAGE_LIBRARY
int main(int argc,char**argv){assert(argc>=4);setup();geom();L p=pack(stoul(argv[1])),r=pack(stoul(argv[2]));buildDescriptors(p,r);string tf=argc>5?argv[5]:"";buildTable(tf);pack6.resize(N6);for(U i=0;i<N6;i++)pack6[i]=pack(i);ifstream in(argv[3]);U a,b;vector<pair<L,L>> families;while(in>>a>>b){L P=pack(a),R=pack(b);assert(gcdp(P,R)==1&&deg(P)<5&&deg(R)==5&&lc(P)==1&&lc(R)==1);families.emplace_back(P,R);}assert(!families.empty());int lim=argc>4?atoi(argv[4]):0;double st=omp_get_wtime();struct Work{int fi;double score;L U0;};vector<Work> work;map<L,vector<Group>> cache;for(int fi=0;fi<(int)families.size();fi++){auto [P,R]=families[fi];if(!cache.count(P))cache[P]=groups(P);auto &g=cache[P];for(int j=0;j<(lim?min(lim,(int)g.size()):(int)g.size());j++)if(g[j].score>-1e90)work.push_back({fi,g[j].score,g[j].u});}sort(work.begin(),work.end(),[](auto&a,auto&b){if(a.score!=b.score)return a.score>b.score;return tie(a.fi,a.U0)<tie(b.fi,b.U0);});cerr<<"families="<<families.size()<<" distinct low="<<cache.size()<<" groups="<<work.size()<<"\n";atomic<L> done(0),holes(0);
 #pragma omp parallel for schedule(dynamic,1)
 for(size_t i=0;i<work.size();i++){auto w=work[i];auto [P,R]=families[w.fi];L z=0;for(int b=0;b<Q;b++)z+=searchGroup(P,R,w.U0,b,w.fi);holes+=z;L k=++done;if(k%10000==0){
 #pragma omp critical
 cerr<<"groups="<<k<<"/"<<work.size()<<" holes="<<holes<<" score="<<w.score<<" seconds="<<omp_get_wtime()-st<<"\n";}}
 cerr<<"DONE groups="<<done<<"/"<<work.size()<<" holes="<<holes<<" winners="<<winners<<" seconds="<<omp_get_wtime()-st<<"\n";return 0;}
#endif
