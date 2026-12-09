/* Exact determinant-signature table and sampled rational-pencil specialization.
   g++ -O3 -march=native -fopenmp -std=c++17 -DPRIME=7 rank8_prime_search.cpp -o rank8_search
   ./rank8_search b c d seed triple_draws fourth_draws f_draws [minTripleRank=8]
   Every reported positive is exact; absence of positives is only for sampled data. */
#include <bits/stdc++.h>
#include <immintrin.h>
#include <omp.h>
using namespace std; using W=uint64_t; using U=uint64_t;
#ifndef PRIME
#define PRIME 7
#endif
constexpr int Q=PRIME; static_assert(Q==3||Q==5||Q==7);
constexpr U qp(int i){U v=1;while(i--)v*=Q;return v;}
constexpr W ONES=0x1111111111111111ull,HIGH=0x8888888888888888ull;
W scTab[Q][65536],packTab[qp(4)]; U codeTab[65536]; int iv[Q];
W lowmask[4],sigmask; vector<W> table((qp(11)+63)/64); U marked=0;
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
W mul(W a,W b){assert(!a||!b||deg(a)+deg(b)<16);W z=0;while(b){int k=deg(b),c=at(b,k);z=add(z,sc(a,c)<<(4*k));b^=W(c)<<(4*k);}return z;}
W remp(W a,W b){int d=deg(b),c=iv[at(b,d)];assert(b);while(a&&deg(a)>=d)a=sub(a,sc(b,(at(a,deg(a))*c)%Q)<<(4*(deg(a)-d)));return a;}
W gcdp(W a,W b){while(b){W t=remp(a,b);a=b;b=t;}return a?norm(a):0;}
inline U sigindex(W t){W z=_pext_u64(t,sigmask);return codeTab[z&65535]+qp(4)*codeTab[z>>16&65535]+qp(8)*codeTab[z>>32];}
inline bool real(W t){assert(t);if(!(t&15)){int k=__builtin_ctzll(t)/4;for(int i=0;i<4;i++)if(k>>i&1){int s=4<<i;t=((t&lowmask[i])<<s)|((t&~lowmask[i])>>s);}}if((t&15)!=1)t=sc(t,iv[t&15]);for(int i=0;i<4;i++){int a=at(t,1<<i);if(a)t=add(t,sc((t&lowmask[i])<<(4<<i),Q-a));}U s=sigindex(t);return (table[s>>6]>>(s&63))&1;}
int M[4][4],edges[6][2]={{0,1},{0,2},{1,2},{0,3},{1,3},{2,3}};vector<array<int,2>> fv;
inline int mod(int x){int z=x%Q;return z<0?z+Q:z;}
int tri(int i,int j,int k){return mod(M[i][j]*M[j][k]*M[k][i]+M[i][k]*M[k][j]*M[j][i]);}
int cyc(int i,int j,int k){return M[0][i]*M[i][j]*M[j][k]*M[k][0];}
void emit(){int p[6];for(int i=0;i<6;i++)p[i]=M[edges[i][0]][edges[i][1]]*M[edges[i][1]][edges[i][0]]%Q;int d=mod(p[0]*p[5]+p[1]*p[4]+p[2]*p[3]-cyc(1,2,3)-cyc(1,3,2)-cyc(2,1,3)-cyc(2,3,1)-cyc(3,1,2)-cyc(3,2,1));W t=0;for(int i=0;i<6;i++)t|=W(mod(-p[i]))<<(4*((1<<edges[i][0])|(1<<edges[i][1])));t|=W(tri(0,1,2))<<28|W(tri(0,1,3))<<44|W(tri(0,2,3))<<52|W(tri(1,2,3))<<56|W(d)<<60;U k=sigindex(t);W b=1ull<<(k&63);if(!(table[k>>6]&b)){table[k>>6]|=b;marked++;}}
void vals(int k){if(k==(int)fv.size()){emit();return;}auto [i,j]=fv[k];for(int a=1;a<Q;a++)M[i][j]=a,vals(k+1);}
void realsetup(){double st=omp_get_wtime();for(int z=0;z<4096;z++){int parent[4]={0,1,2,3};auto get=[&](int i){while(i!=parent[i])i=parent[i];return i;};memset(M,0,sizeof(M));fv.clear();for(int e=0;e<6;e++){int s=z>>(2*e)&3,i=edges[e][0],j=edges[e][1];if(!s)continue;int x=get(i),y=get(j);bool tree=x!=y;if(tree)parent[x]=y;if(s&1){if(tree)M[i][j]=1;else fv.push_back({i,j});}if(s&2){if(tree&&!(s&1))M[j][i]=1;else fv.push_back({j,i});}}assert(fv.size()<=9);vals(0);}cerr<<"SIGNATURES "<<marked<<" seconds="<<omp_get_wtime()-st<<"\n";}
using Pair=array<W,2>;
vector<Pair> pencils(int d){vector<Pair> v;for(int i=0;i<d;i++)for(U x=0;x<qp(i);x++)for(U y=0;y<qp(d-1);y++){W a=mon(i)|pack(x),b=mon(d);U t=y;for(int j=0;j<d;j++)if(j!=i){b|=W(t%Q)<<(4*j);t/=Q;}assert(!t);if(gcdp(a,b)==1)v.push_back({a,b});}assert(v.size()==qp(2*d-2));return v;}
struct Map{W p[16]={},lift[16]={};vector<W> ker;int rank=0;bool insert(W v,W t){while(v){int k=deg(v),a=at(v,k);if(!p[k]){p[k]=sc(v,iv[a]);lift[k]=sc(t,iv[a]);rank++;return false;}v=sub(v,sc(p[k],a));t=sub(t,sc(lift[k],a));}assert(t);ker.push_back(t);return true;}pair<W,W> reduce(W v)const{W t=0;for(int k=15;k>=0;k--)if(p[k]&&at(v,k)){int a=at(v,k);v=sub(v,sc(p[k],a));t=add(t,sc(lift[k],a));}return {v,t};}};
inline bool addgood(vector<W>&S,W x,U&checks){int n=S.size();for(W z:S){checks++;if(real(add(z,x)))return false;}S.resize(Q*n);for(int a=1;a<Q;a++){W t=sc(x,a);for(int j=0;j<n;j++)S[a*n+j]=add(S[j],t);}return true;}
array<W,8> triple(Pair A,Pair B,Pair C){array<W,8> v;for(int i=0;i<8;i++)v[i]=mul(mul(A[i&1],B[i>>1&1]),C[i>>2]);return v;}
int rank8(const array<W,8>&v){Map m;for(int i=0;i<8;i++)m.insert(v[i],mon(i));return m.rank;}
struct Field{W f;static constexpr W mask=(1ull<<44)-1;W mx(W a)const{return sub((a<<4)&mask,sc(f,at(a,10)));}W mm(W a,W b)const{W z=0;for(int i=10;i>=0;i--)z=add(mx(z),sc(a,at(b,i)));return z;}W pow(W a,U n)const{W z=1;while(n){if(n&1)z=mm(z,a);a=mm(a,a);n>>=1;}return z;}bool irr()const{W g=mon(11)|f;for(int a=0;a<Q;a++){int z=0;for(int i=11;i>=0;i--)z=(z*a+at(g,i))%Q;if(!z)return false;}return pow(mon(1),qp(11))==mon(1);}};
vector<W> extra(const Map&m,W f,int D){Map M;W l[5]={};for(int i=0;i<=D-11;i++){auto [v,t]=m.reduce(f<<(4*i));l[i]=t;M.insert(v,mon(i));}vector<W> out;for(W v:M.ker){W t=0;for(int i=0;i<=D-11;i++)t=add(t,sc(l[i],at(v,i)));assert(t);out.push_back(t);}return out;}
struct Stats{U families=0,rationalgood=0,all3=0,mods=0,holes=0,win=0,checks=0,ratchecks=0,rankdrops=0;};
int main(int argc,char**argv){setup();assert(argc>=8);int b=atoi(argv[1]),c=atoi(argv[2]),d=atoi(argv[3]),D=1+b+c+d;U seed=stoull(argv[4]),N=stoull(argv[5]),M=stoull(argv[6]),F=stoull(argv[7]);int tr=argc>8?atoi(argv[8]):8;assert(2<=b&&b<=c&&c<=d&&d<=5&&11<=D&&D<=15);realsetup();auto Bs=pencils(b),Cs=b==c?Bs:pencils(c),Ds=pencils(d);cerr<<"PENCILS "<<Bs.size()<<","<<Cs.size()<<","<<Ds.size()<<"\n";Pair A={1,16};Stats global;double st=omp_get_wtime();atomic<U> progress(0);atomic<bool> stop(false);
#pragma omp parallel
 {mt19937_64 rng(seed+31415927*omp_get_thread_num());Stats S;
#pragma omp for schedule(static)
 for(U it=0;it<N;it++){if(stop)continue;Pair B,C;array<W,8> V;do{B=Bs[rng()%Bs.size()];C=Cs[rng()%Cs.size()];V=triple(A,B,C);}while(B==C||rank8(V)<tr);for(U j=0;j<M&&!stop;j++){Pair H=Ds[rng()%Ds.size()];if(H==B||H==C)continue;S.families++;Map m;vector<W> K{0};bool ok=true;for(int k=0;k<16;k++)if(m.insert(mul(V[k&7],H[k>>3]),mon(k))&&!addgood(K,m.ker.back(),S.ratchecks)){ok=false;break;}if(!ok)continue;S.rationalgood++;bool all3=rank8(triple(A,B,H))==8&&rank8(triple(A,C,H))==8&&rank8(triple(B,C,H))==8&&rank8(V)==8;if(all3)S.all3++;if(tr==8&&!all3)continue;shuffle(K.begin(),K.end(),rng);
 bool full=m.rank==D+1;vector<W> low,high;if(full&&D==11){W l[12];for(int k=0;k<12;k++){auto [v,t]=m.reduce(mon(k));assert(!v);l[k]=t;}low.resize(qp(6));high.resize(qp(5));for(U k=0;k<low.size();k++){U x=k;W t=0;for(int z=0;z<6;z++,x/=Q)t=add(t,sc(l[z],x%Q));low[k]=t;}for(U k=0;k<high.size();k++){U x=k;W t=l[11];for(int z=6;z<11;z++,x/=Q)t=add(t,sc(l[z],x%Q));high[k]=t;}}
 for(U i=0;i<F&&!stop;i++){U f0=rng()%qp(11);W f=mon(11)|pack(f0);vector<W> ext;if(full&&D==11)ext={add(low[f0%qp(6)],high[f0/qp(6)])};else ext=extra(m,f,D);if(m.ker.size()+ext.size()!=5){S.rankdrops++;continue;}S.mods++;ok=true; if(ext.size()==1){for(W k:K){S.checks++;if(real(add(k,ext[0]))){ok=false;break;}}}else{auto L=K;for(W v:ext)if(!addgood(L,v,S.checks)){ok=false;break;}}if(!ok)continue;S.holes++;bool irr=Field{pack(f0)}.irr();if(irr)S.win++;
#pragma omp critical
 {cout<<(irr?"WIN ":"HOLE ")<<"pattern="<<b<<","<<c<<","<<d<<" B="<<code(B[0])<<","<<code(B[1])<<" C="<<code(C[0])<<","<<code(C[1])<<" D="<<code(H[0])<<","<<code(H[1])<<" f="<<f0<<" all3="<<all3<<" rank="<<m.rank<<" thread="<<omp_get_thread_num()<<" i="<<it<<","<<j<<","<<i<<"\n";cout.flush();}if(irr)stop=true;
 }}U n=++progress;if(n%100==0){
#pragma omp critical
 {cerr<<"PROGRESS triples="<<n<<" thread="<<omp_get_thread_num()<<" fam="<<S.families<<" good="<<S.rationalgood<<" all3="<<S.all3<<" mods="<<S.mods<<" holes="<<S.holes<<" checks="<<S.checks<<" sec="<<omp_get_wtime()-st<<"\n";}}}
#pragma omp critical
 {global.families+=S.families;global.rationalgood+=S.rationalgood;global.all3+=S.all3;global.mods+=S.mods;global.holes+=S.holes;global.win+=S.win;global.checks+=S.checks;global.ratchecks+=S.ratchecks;global.rankdrops+=S.rankdrops;}}
 cerr<<"DONE triples="<<progress<<" families="<<global.families<<" good="<<global.rationalgood<<" all3="<<global.all3<<" mods="<<global.mods<<" holes="<<global.holes<<" wins="<<global.win<<" checks="<<global.checks<<" rationalchecks="<<global.ratchecks<<" rankdrops="<<global.rankdrops<<" sec="<<omp_get_wtime()-st<<"\n";
}
