/* All q=7, m=11 four distinct Frobenius conjugates of one slope.
   g++ -O3 -march=native -fopenmp -std=c++17 frobenius_quadruples25.cpp -o frob25
   ./frob25 orbits /path/to/reps.bin
   OMP_NUM_THREADS=4 ./frob25 search /path/to/reps.bin [start] [count]
   Exact determinant signatures: support-forest normalization of
   rank8_prime_search.cpp (A25, 2026-12-08). Polynomial arithmetic is new. */
#include <bits/stdc++.h>
#include <immintrin.h>
#include <omp.h>
using namespace std; using W=uint64_t; using U=uint64_t;
constexpr int Q=7;
constexpr U qp(int i){U v=1;while(i--)v*=Q;return v;}
constexpr W ONES=0x1111111111111111ull,HIGH=0x8888888888888888ull;
W scTab[Q][65536],packTab[qp(4)]; U codeTab[65536]; int iv[Q];
W lowmask[4],sigmask; vector<W> table; U marked=0;
inline W add(W a,W b){W x=a+b,z=(x+(8-Q)*ONES)&HIGH;return x-((z>>3)*Q);}
inline W sc(W a,int c){return scTab[c][a&65535]|(scTab[c][a>>16&65535]<<16)|(scTab[c][a>>32&65535]<<32)|(scTab[c][a>>48]<<48);}
inline W sub(W a,W b){return add(a,sc(b,Q-1));}
inline int at(W a,int i){return (a>>(4*i))&15;}
inline int deg(W a){return a?(63-__builtin_clzll(a))/4:-1;}
inline W mon(int i){assert(0<=i&&i<16);return 1ull<<(4*i);}
inline W norm(W a){assert(a);return sc(a,iv[at(a,deg(a))]);}
W pack(U a){W z=0;for(int i=0;a;i++,a/=qp(4)){assert(i<4);z|=packTab[a%qp(4)]<<(16*i);}return z;}
U code(W a){return codeTab[a&65535]+qp(4)*codeTab[a>>16&65535]+qp(8)*codeTab[a>>32&65535]+qp(12)*codeTab[a>>48];}
void setup(){for(int i=1;i<Q;i++)for(int j=1;j<Q;j++)if(i*j%Q==1)iv[i]=j;for(U i=0;i<qp(4);i++){U j=i;W z=0;for(int k=0;k<4;k++){z|=W(j%Q)<<(4*k);j/=Q;}packTab[i]=z;codeTab[z]=i;for(int s=0;s<Q;s++){W w=0;for(int k=0;k<4;k++)w|=W(at(z,k)*s%Q)<<(4*k);scTab[s][z]=w;}}for(int i=0;i<4;i++)for(int j=0;j<16;j++)if(!(j>>i&1))lowmask[i]|=15*mon(j);for(int j=0;j<16;j++)if(__builtin_popcount(j)>=2)sigmask|=15*mon(j);}
// fixed irreducible f=X^11+X+3; verified below by degree-prime test.
constexpr W F0=0x13, FMASK=(1ull<<44)-1, F=(1ull<<44)|F0;
W red[Q],ft[3][qp(4)];
inline W mx(W a){return add((a<<4)&FMASK,red[at(a,10)]);}
inline W mm(W a,W b){W z=0;for(int i=deg(b);i>=0;i--)z=add(mx(z),sc(a,at(b,i)));return z;}
W pw(W a,U n){W z=1;while(n){if(n&1)z=mm(z,a);a=mm(a,a);n>>=1;}return z;}
W inverse(W a){assert(a);W r=F,s=a,u=0,v=1;while(s){while(r&&deg(r)>=deg(s)){int k=deg(r)-deg(s),c=at(r,deg(r))*iv[at(s,deg(s))]%Q;r=sub(r,sc(s,c)<<(4*k));u=sub(u,sc(v,c)<<(4*k));}swap(r,s);swap(u,v);}assert(deg(r)==0&&deg(u)<11);return sc(u,iv[at(r,0)]);}
inline W frob(W a){return add(add(ft[0][codeTab[a&65535]],ft[1][codeTab[a>>16&65535]]),ft[2][codeTab[a>>32]]);}
void fieldsetup(){for(int i=0;i<Q;i++)red[i]=sc(F0,(Q-i)%Q);for(int i=0;i<Q;i++){int v=0;for(int j=11;j>=0;j--)v=(v*i+at(F,j))%Q;assert(v);}assert(pw(mon(1),qp(11))==mon(1));W fp[12];fp[0]=1;for(int i=1;i<12;i++)fp[i]=mm(fp[i-1],pw(mon(1),Q));for(int g=0;g<3;g++)for(U t=0;t<qp(4);t++){U v=t;W z=0;for(int j=0;j<4;j++,v/=Q)z=add(z,sc(fp[4*g+j],v%Q));ft[g][t]=z;}
 mt19937_64 rng(20261209);for(int i=0;i<10000;i++){W a=pack(1+rng()%(qp(11)-1));assert(mm(a,inverse(a))==1);assert(frob(a)==pw(a,Q));W b=a;for(int j=0;j<11;j++)b=frob(b);assert(a==b);}cerr<<"FIELD PASS f=X^11+X+3, 10000 inverse/Frobenius cross-checks\n";}
inline U sigindex(W t){W z=_pext_u64(t,sigmask);return codeTab[z&65535]+qp(4)*codeTab[z>>16&65535]+qp(8)*codeTab[z>>32];}
inline bool real(W t){assert(t);if(!(t&15)){int k=__builtin_ctzll(t)/4;for(int i=0;i<4;i++)if(k>>i&1){int s=4<<i;t=((t&lowmask[i])<<s)|((t&~lowmask[i])>>s);}}if((t&15)!=1)t=sc(t,iv[t&15]);for(int i=0;i<4;i++){int a=at(t,1<<i);if(a)t=add(t,sc((t&lowmask[i])<<(4<<i),Q-a));}U s=sigindex(t);return (table[s>>6]>>(s&63))&1;}
int M[4][4],edges[6][2]={{0,1},{0,2},{1,2},{0,3},{1,3},{2,3}};vector<array<int,2>> fv;
inline int mod(int x){int z=x%Q;return z<0?z+Q:z;}
int tri(int i,int j,int k){return mod(M[i][j]*M[j][k]*M[k][i]+M[i][k]*M[k][j]*M[j][i]);}
int cyc(int i,int j,int k){return M[0][i]*M[i][j]*M[j][k]*M[k][0];}
void emit(){int p[6];for(int i=0;i<6;i++)p[i]=M[edges[i][0]][edges[i][1]]*M[edges[i][1]][edges[i][0]]%Q;int d=mod(p[0]*p[5]+p[1]*p[4]+p[2]*p[3]-cyc(1,2,3)-cyc(1,3,2)-cyc(2,1,3)-cyc(2,3,1)-cyc(3,1,2)-cyc(3,2,1));W t=0;for(int i=0;i<6;i++)t|=W(mod(-p[i]))<<(4*((1<<edges[i][0])|(1<<edges[i][1])));t|=W(tri(0,1,2))<<28|W(tri(0,1,3))<<44|W(tri(0,2,3))<<52|W(tri(1,2,3))<<56|W(d)<<60;U k=sigindex(t);W b=1ull<<(k&63);if(!(table[k>>6]&b)){table[k>>6]|=b;marked++;}}
void vals(int k){if(k==(int)fv.size()){emit();return;}auto [i,j]=fv[k];for(int a=1;a<Q;a++)M[i][j]=a,vals(k+1);}
void realsetup(){table.resize((qp(11)+63)/64);double st=omp_get_wtime();for(int z=0;z<4096;z++){int parent[4]={0,1,2,3};auto get=[&](int i){while(i!=parent[i])i=parent[i];return i;};memset(M,0,sizeof(M));fv.clear();for(int e=0;e<6;e++){int s=z>>(2*e)&3,i=edges[e][0],j=edges[e][1];if(!s)continue;int x=get(i),y=get(j);bool tree=x!=y;if(tree)parent[x]=y;if(s&1){if(tree)M[i][j]=1;else fv.push_back({i,j});}if(s&2){if(tree&&!(s&1))M[j][i]=1;else fv.push_back({j,i});}}assert(fv.size()<=9);vals(0);}cerr<<"SIGNATURES "<<marked<<" seconds="<<omp_get_wtime()-st<<"\n";}
inline W anorm(W a){a&=~15ull;assert(a);return norm(a);}
constexpr U NREP=(qp(10)-1)/(Q-1), NORB=(qp(11)-Q)/(Q*(Q*Q-1)*11);
inline U index(W a){assert(at(a,0)==0&&at(a,deg(a))==1);int d=deg(a);return (qp(d-1)-1)/(Q-1)+code(a>>4)-qp(d-1);}
void orbitlist(const char*path){double st=omp_get_wtime();vector<W> seen((NREP+63)/64);vector<W> reps;reps.reserve(NORB);U visited=0;for(int d=1;d<=10;d++)for(U low=0;low<qp(d-1);low++){W a=mon(d)|(pack(low)<<4);U i=index(a);if((seen[i>>6]>>(i&63))&1)continue;reps.push_back(a);W v[Q+1];v[0]=a;for(int j=0;j<Q;j++)v[j+1]=anorm(inverse(a|W(j)));for(W b:v)for(int j=0;j<11;j++){U k=index(b);assert(k<NREP);W mask=1ull<<(k&63);assert(!(seen[k>>6]&mask));seen[k>>6]|=mask;visited++;b=anorm(frob(b));}if(reps.size()%50000==0)cerr<<"ORBITS "<<reps.size()<<" visited="<<visited<<" seconds="<<omp_get_wtime()-st<<"\n";}
 assert(reps.size()==NORB&&visited==NREP);ofstream out(path,ios::binary);out.write(reinterpret_cast<char*>(reps.data()),reps.size()*sizeof(W));assert(out);cerr<<"ORBIT DONE reps="<<reps.size()<<" visited="<<visited<<" expected="<<NREP<<" seconds="<<omp_get_wtime()-st<<"\n";}
vector<array<int,4>> patterns(){vector<array<int,4>> out;for(int a=1;a<11;a++)for(int b=a+1;b<11;b++)for(int c=b+1;c<11;c++){array<int,4> v{0,a,b,c},m=v;for(int j=1;j<11;j++){array<int,4>w;for(int i=0;i<4;i++)w[i]=(v[i]+j)%11;sort(w.begin(),w.end());m=min(m,w);}if(m==v)out.push_back(v);}assert(out.size()==30);return out;}
struct Map{W p[11]={},lift[11]={},ker[16]={};int rank=0,kdim=0;void insert(W v,W t){while(v){int k=deg(v),a=at(v,k);if(!p[k]){p[k]=sc(v,iv[a]);lift[k]=sc(t,iv[a]);rank++;return;}v=sub(v,sc(p[k],a));t=sub(t,sc(lift[k],a));}assert(t);ker[kdim++]=t;}};
inline bool good(const Map&m,W*S,U&checks){int n=1;S[0]=0;if(m.rank<9)return false;for(int i=0;i<m.kdim;i++){W v=m.ker[i];for(int j=0;j<n;j++){checks++;if(real(add(S[j],v)))return false;}if(i+1==m.kdim)return true;for(int c=1;c<Q;c++){W z=sc(v,c);for(int j=0;j<n;j++)S[c*n+j]=add(S[j],z);}n*=Q;}return true;}
void search(const char*path,U start,U count){ifstream f(path,ios::binary|ios::ate);assert(f);U n=f.tellg()/sizeof(W);assert(n==NORB);vector<W> reps(n);f.seekg(0);f.read(reinterpret_cast<char*>(reps.data()),n*sizeof(W));assert(f);assert(start<=n);count=min(count,n-start);auto pat=patterns();realsetup();double st=omp_get_wtime();atomic<U> progress(0),win(0);U totalChecks=0,rankHist[12]={},patwins[30]={};
#pragma omp parallel
 {vector<W>S(qp(6));U checks=0,rankh[12]={},pwins[30]={};
#pragma omp for schedule(dynamic,64)
 for(U it=start;it<start+count;it++){W a[11];a[0]=reps[it];for(int i=1;i<11;i++)a[i]=frob(a[i-1]);W prod[11][11]{};for(int i=0;i<11;i++)for(int j=i+1;j<11;j++)prod[i][j]=mm(a[i],a[j]);for(int p=0;p<30;p++){auto v=pat[p];int i=v[0],j=v[1],k=v[2],l=v[3];assert(i==0);W col[16]={1,a[i],a[j],prod[i][j],a[k],prod[i][k],prod[j][k],mm(prod[i][j],a[k]),a[l],prod[i][l],prod[j][l],mm(prod[i][j],a[l]),prod[k][l],mm(prod[i][k],a[l]),mm(prod[j][k],a[l]),mm(prod[i][j],prod[k][l])};Map m;for(int z=0;z<16;z++)m.insert(col[z],mon(z));rankh[m.rank]++;if(good(m,S.data(),checks)){win++;pwins[p]++;
#pragma omp critical
 {cout<<"WIN rep="<<it<<" a="<<code(a[0])<<" pattern="<<p<<" inds="<<i<<","<<j<<","<<k<<","<<l<<" slopes="<<code(a[i])<<","<<code(a[j])<<","<<code(a[k])<<","<<code(a[l])<<" rank="<<m.rank<<" kernel=";for(int h=0;h<m.kdim;h++)cout<<code(m.ker[h])<<",";cout<<endl;}}}U p=++progress;if(p%10000==0){
#pragma omp critical
 {cerr<<"PROGRESS reps="<<p<<" trials="<<30*p<<" wins="<<win<<" seconds="<<omp_get_wtime()-st<<"\n";}}}
#pragma omp critical
 {totalChecks+=checks;for(int i=0;i<12;i++)rankHist[i]+=rankh[i];for(int i=0;i<30;i++)patwins[i]+=pwins[i];}}
 cerr<<"DONE start="<<start<<" reps="<<progress<<" trials="<<30*progress<<" wins="<<win<<" checks="<<totalChecks<<" ranks=";for(int i=0;i<12;i++)if(rankHist[i])cerr<<i<<":"<<rankHist[i]<<",";cerr<<" seconds="<<omp_get_wtime()-st<<"\n";for(int p=0;p<30;p++)if(patwins[p])cerr<<"PATTERN WIN "<<p<<" count="<<patwins[p]<<"\n";}
// Norm-torus product of two Frobenius conjugates, with a third
// Frobenius conjugate as fourth pencil; all 21 nonsplit axes.
void torussearch(const char*path,U start,U count,int kmin,int kmax){ifstream f(path,ios::binary|ios::ate);assert(f);U n=f.tellg()/sizeof(W);assert(n==NORB);vector<W> reps(n);f.seekg(0);f.read(reinterpret_cast<char*>(reps.data()),n*sizeof(W));assert(f);assert(start<=n&&1<=kmin&&kmin<=kmax&&kmax<=5);count=min(count,n-start);vector<array<int,2>> axes;for(int t=0;t<Q;t++)for(int n0=1;n0<Q;n0++){bool irr=true;for(int x=0;x<Q;x++)if(mod(x*x-t*x+n0)==0)irr=false;if(irr)axes.push_back({t,n0});}assert(axes.size()==21);realsetup();double st=omp_get_wtime();atomic<U> progress(0),win(0);U totalChecks=0,rankHist[12]={},patwins[5][11]={};U trialsPer=(kmax-kmin+1)*9*axes.size();
#pragma omp parallel
 {vector<W>S(qp(6));U checks=0,rankh[12]={},pwins[5][11]={};
#pragma omp for schedule(dynamic,32)
 for(U it=start;it<start+count;it++){W a[11];a[0]=reps[it];for(int i=1;i<11;i++)a[i]=frob(a[i-1]);for(int k=kmin;k<=kmax;k++){W A[3]={1,a[0],mm(a[0],a[0])},B[3]={1,a[k],mm(a[k],a[k])};W X[3][3],Y[3][3];for(int i=0;i<3;i++)for(int j=0;j<3;j++)X[i][j]=i==0?B[j]:j==0?A[i]:mm(A[i],B[j]);W u0[Q][4],u1[Q][4];for(int t=0;t<Q;t++)for(int h=0;h<4;h++){int i=h&1,j=h>>1;u0[t][h]=sub(add(X[i+1][j],X[i][j+1]),sc(X[i][j],t));u1[t][h]=sub(X[i+1][j+1],sc(X[i][j],t));}
 for(int l=1;l<11;l++)if(l!=k){for(int i=0;i<3;i++)for(int j=0;j<3;j++)Y[i][j]=mm(X[i][j],a[l]);W v0[Q][4],v1[Q][4];for(int t=0;t<Q;t++)for(int h=0;h<4;h++){int i=h&1,j=h>>1;v0[t][h]=sub(add(Y[i+1][j],Y[i][j+1]),sc(Y[i][j],t));v1[t][h]=sub(Y[i+1][j+1],sc(Y[i][j],t));}
 for(auto ax:axes){int t=ax[0],n0=ax[1];Map m;for(int h=0;h<4;h++)m.insert(u0[t][h],mon(h));for(int h=0;h<4;h++)m.insert(u1[n0][h],mon(h+4));for(int h=0;h<4;h++)m.insert(v0[t][h],mon(h+8));for(int h=0;h<4;h++)m.insert(v1[n0][h],mon(h+12));rankh[m.rank]++;if(good(m,S.data(),checks)){win++;pwins[k-1][l]++;
#pragma omp critical
 {cout<<"TORUS WIN rep="<<it<<" a="<<code(a[0])<<" k="<<k<<" l="<<l<<" t="<<t<<" n="<<n0<<" slopes="<<code(a[0])<<","<<code(a[k])<<","<<code(mm(sub(X[1][1],W(n0)),inverse(sub(add(a[0],a[k]),W(t)))))<<","<<code(a[l])<<" rank="<<m.rank<<" kernel=";for(int h=0;h<m.kdim;h++)cout<<code(m.ker[h])<<",";cout<<endl;}}}
 }}U p=++progress;if(p%10000==0){
#pragma omp critical
 {cerr<<"TORUS PROGRESS reps="<<p<<" trials="<<trialsPer*p<<" wins="<<win<<" seconds="<<omp_get_wtime()-st<<"\n";}}}
#pragma omp critical
 {totalChecks+=checks;for(int i=0;i<12;i++)rankHist[i]+=rankh[i];for(int k=0;k<5;k++)for(int l=0;l<11;l++)patwins[k][l]+=pwins[k][l];}}
 cerr<<"TORUS DONE start="<<start<<" reps="<<progress<<" k="<<kmin<<".."<<kmax<<" trials="<<trialsPer*progress<<" wins="<<win<<" checks="<<totalChecks<<" ranks=";for(int i=0;i<12;i++)if(rankHist[i])cerr<<i<<":"<<rankHist[i]<<",";cerr<<" seconds="<<omp_get_wtime()-st<<"\n";for(int k=0;k<5;k++)for(int l=0;l<11;l++)if(patwins[k][l])cerr<<"TORUS PATTERN WIN "<<k+1<<","<<l<<" count="<<patwins[k][l]<<"\n";}
int main(int argc,char**argv){setup();fieldsetup();assert(argc>=3);string cmd=argv[1];if(cmd=="orbits")orbitlist(argv[2]);else if(cmd=="search")search(argv[2],argc>3?stoull(argv[3]):0,argc>4?stoull(argv[4]):NORB);else if(cmd=="torus")torussearch(argv[2],argc>3?stoull(argv[3]):0,argc>4?stoull(argv[4]):NORB,argc>5?atoi(argv[5]):1,argc>6?atoi(argv[6]):5);else assert(false);}
