// Exact rank-five binary odd boundary saturation exclusion, Agent 40.
// g++ -O3 -std=c++17 -fopenmp saturation5.cpp -o saturation5
// OMP_NUM_THREADS=4 ./saturation5 [first_orbit_index [end_orbit_index]]
// All arithmetic is integer. No LP solver, external input, or random sampling.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <unordered_map>
#include <vector>
using namespace std;
constexpr int W=16, V=1024, MAXCOL=320;
using Bits=array<uint64_t,W>;
struct Hash { size_t operator()(const Bits&a) const {uint64_t h=1469598103934665603ull;for(auto v:a)h=(h^v)*1099511628211ull;return h;} };
int m[8][8], iv[8], tx[4]={0,2,4,6}, xc[8]={0,-1,1,-1,2,-1,3,-1};
int mul(int a,int b){int z=0;while(b){if(b&1)z^=a;b>>=1;a<<=1;if(a&8)a^=11;}return z;}
int lin(int x,int a,int b,int c=0){return ((x&1)?a:0)^((x&2)?b:0)^((x&4)?c:0);}
int pt(int x,int b,int c,int d){return (x<<8)|(b<<5)|(c<<2)|d;}
void put(Bits&a,int x){a[x/64]|=1ull<<(x%64);}
bool has(const Bits&a,int x){return (a[x/64]>>(x%64))&1;}
bool disj(const Bits&a,const Bits&b){for(int w=0;w<W;w++)if(a[w]&b[w])return false;return true;}
void add(Bits&a,const Bits&b){for(int w=0;w<W;w++)a[w]|=b[w];}
int count(const Bits&a){int s=0;for(auto w:a)s+=__builtin_popcountll(w);return s;}
template<class F> void each(const Bits&a,F f){for(int w=0;w<W;w++){uint64_t z=a[w];while(z){f(w*64+__builtin_ctzll(z));z&=z-1;}}}
vector<Bits> candidates(Bits& T){
    for(int a=0;a<8;a++)for(int b=0;b<8;b++)m[a][b]=mul(a,b);
    for(int a=1;a<8;a++)for(int b=1;b<8;b++)if(m[a][b]==1)iv[a]=b;
    for(int x=0;x<4;x++)for(int b=0;b<8;b++)for(int c=0;c<8;c++)for(int d=0;d<4;d++){
        int p=pt(x,b,c,d);if(!p)continue;
        bool forbidden=x?(d==(m[m[b][c]][iv[tx[x]]]>>1)):((b==0)!=(c==0));
        if(!forbidden)put(T,p);
    }
    assert(count(T)==775);vector<Bits>B;long long n[3]={};unordered_map<Bits,int,Hash>seen;
    auto emit=[&](Bits s,int r){s[0]&=~1ull;assert(count(s)==31);for(int w=0;w<W;w++)assert(!(s[w]&~T[w]));assert(seen.emplace(s,B.size()).second);B.push_back(s);n[r]++;};
    for(int f1=1;f1<8;f1++)for(int f2=1;f2<8;f2++)for(int f3=1;f3<8;f3++){
        if(f1==f2||f3==f1||f3==f2||f3==(f1^f2))continue;int fv[8];for(int b=0;b<8;b++)fv[b]=lin(b,f1,f2,f3);
        {Bits v{};for(int b=0;b<8;b++)for(int d=0;d<4;d++)put(v,pt(0,b,fv[b],d));emit(v,0);}
        for(int p=1;p<4;p++)for(int t=1;t<4;t++){
            int e=t==1?2:1;auto proj=[&](int d){return d==0||d==t?0:e;};
            for(int c1=0;c1<8;c1++)for(int g=0;g<8;g++){
                auto gg=[&](int b){return (__builtin_popcount(g&b)&1)?e:0;};bool ok=true;
                for(int b=0;b<8;b++)if((gg(b)^e)==proj(m[m[b][fv[b]^c1]][iv[tx[p]]]>>1)){ok=false;break;}
                if(!ok)continue;Bits v{};for(int xx=0;xx<2;xx++)for(int b=0;b<8;b++)for(int tt=0;tt<2;tt++)put(v,pt(xx?p:0,b,fv[b]^(xx?c1:0),gg(b)^(xx?e:0)^(tt?t:0)));emit(v,1);
            }
        }
        for(int c1=0;c1<8;c1++)for(int c2=0;c2<8;c2++){
            int h[4][8];for(int x=1;x<4;x++)for(int b=0;b<8;b++)h[x][b]=m[m[b][fv[b]^lin(x,c1,c2)]][iv[tx[x]]]>>1;
            for(int g1=0;g1<4;g1++)for(int g2=0;g2<4;g2++)for(int g3=0;g3<4;g3++){
                int mask[4]={};for(int x=1;x<4;x++)for(int b=0;b<8;b++)mask[x]|=1<<(h[x][b]^lin(b,g1,g2,g3));if(mask[1]==15||mask[2]==15||mask[3]==15)continue;
                for(int d1=1;d1<4;d1++)for(int d2=1;d2<4;d2++){
                    if(d1==d2||(mask[1]>>d1&1)||(mask[2]>>d2&1)||(mask[3]>>(d1^d2)&1))continue;
                    Bits v{};for(int x=0;x<4;x++)for(int b=0;b<8;b++)put(v,pt(x,b,fv[b]^lin(x,c1,c2),lin(b,g1,g2,g3)^lin(x,d1,d2)));emit(v,2);
                }
            }
        }
    }
    assert(n[0]==168&&n[1]==2016&&n[2]==12544);Bits cov{};for(auto&b:B)add(cov,b);assert(cov==T);
    cout<<"candidate ranks 0,1,2: "<<n[0]<<' '<<n[1]<<' '<<n[2]<<endl;return B;
}
vector<vector<int>> group(const vector<Bits>&B,const Bits&T){
    unordered_map<Bits,int,Hash>lookup;for(int i=0;i<(int)B.size();i++)lookup.emplace(B[i],i);
    vector<vector<int>> gen;
    for(int a=0;a<9;a++){
        int pp[V];Bits TC{};bool used[V]={};for(int v=0;v<V;v++){
            int x=v>>8,b=v>>5&7,c=v>>2&7,d=v&3;
            if(a<6){int s=a<3?1<<a:0,t=a>=3?1<<(a-3):0;pp[v]=pt(x,b^m[t][tx[x]],c^m[s][tx[x]],d^((m[s][b]^m[t][c]^m[m[s][t]][tx[x]])>>1));}
            else if(a==6)pp[v]=pt(xc[m[tx[x]][tx[x]]],m[b][b],m[c][c],m[d<<1][d<<1]>>1);
            else if(a==7)pp[v]=pt(x,c,b,d);
            else pp[v]=pt(x,m[2][b],m[iv[2]][c],d);
            assert(pp[v]>=0&&pp[v]<V&&!used[pp[v]]);used[pp[v]]=true;if(has(T,v))put(TC,pp[v]);
        }
        assert(TC==T);vector<int>g;for(auto&b:B){Bits v{};each(b,[&](int x){put(v,pp[x]);});g.push_back(lookup.at(v));}gen.push_back(move(g));
    }
    auto hash=[](const vector<int>&v){uint64_t h=1469598103934665603ull;for(int x:v)h=(h^uint64_t(x))*1099511628211ull;return h;};
    vector<vector<int>> G(1,vector<int>(B.size()));iota(G[0].begin(),G[0].end(),0);unordered_map<uint64_t,vector<int>>seen;seen[hash(G[0])].push_back(0);
    for(size_t i=0;i<G.size();i++)for(auto&g:gen){vector<int>p(B.size());for(size_t j=0;j<p.size();j++)p[j]=g[G[i][j]];auto&list=seen[hash(p)];bool old=false;for(int k:list)if(G[k]==p){old=true;break;}if(!old){list.push_back(G.size());G.push_back(move(p));}}
    assert(G.size()==2688);return G;
}
bool rank2(const vector<Bits>&B,const vector<int>&D,Bits target){
    Bits piv[V];uint8_t used[V]={};int rank=0;
    for(int idx:D){Bits a=B[idx];for(int w=0;w<W;w++){while(a[w]){int k=w*64+__builtin_ctzll(a[w]);if(!used[k]){used[k]=1;piv[k]=a;rank++;goto next;}for(int l=w;l<W;l++)a[l]^=piv[k][l];}}next:;}
    for(int w=0;w<W;w++)while(target[w]){int k=w*64+__builtin_ctzll(target[w]);if(!used[k])return rank==int(D.size());for(int l=w;l<W;l++)target[l]^=piv[k][l];}return false;
}
struct Tri{Bits a{},b{};};
void add3(Tri&x,const Tri&y,int start,bool neg){for(int l=start;l<W;l++){uint64_t a=x.a[l],b=x.b[l],c=neg?y.b[l]:y.a[l],d=neg?y.a[l]:y.b[l],e=~(a|b),f=~(c|d);x.a[l]=(e&c)|(a&f)|(b&d);x.b[l]=(e&d)|(b&f)|(a&c);}}
bool reduce3(Tri&v,const Tri&p,int w,int k){bool neg=(v.a[w]>>(k%64))&1;add3(v,p,w,neg);return neg;}
// Returns 1 for full-rank modular proof, 2 for modular proof with verified exact relations, 0 otherwise.
int rank3(const vector<Bits>&B,const vector<int>&D,Bits target){
    Tri piv[V],rel[V];uint8_t used[V]={};int rank=0;bool exact=true;
    for(int j=0;j<(int)D.size();j++){
        Tri a{B[D[j]],{}},r{};r.a[j/64]=1ull<<(j%64);bool dep=true;
        for(int w=0;w<W;w++){while(a.a[w]|a.b[w]){int k=w*64+__builtin_ctzll(a.a[w]|a.b[w]);if(!used[k]){used[k]=1;if((a.b[w]>>(k%64))&1){swap(a.a,a.b);swap(r.a,r.b);}piv[k]=a;rel[k]=r;rank++;dep=false;goto next;}bool neg=reduce3(a,piv[k],w,k);add3(r,rel[k],0,neg);}}next:;
        if(dep&&exact){int accum[V]={};assert((r.a[j/64]>>(j%64))&1);for(int c=0;c<=j;c++){int v=int((r.a[c/64]>>(c%64))&1)-int((r.b[c/64]>>(c%64))&1);if(v)each(B[D[c]],[&](int k){accum[k]+=v;});}for(int x:accum)if(x){exact=false;break;}}
    }
    Tri t{target,{}};for(int w=0;w<W;w++)while(t.a[w]|t.b[w]){int k=w*64+__builtin_ctzll(t.a[w]|t.b[w]);if(!used[k])return exact?(rank==int(D.size())?1:2):0;reduce3(t,piv[k],w,k);}return 0;
}
template<int P> int invp(int x){for(int i=1;i<P;i++)if(i*x%P==1)return i;abort();}
template<int P> bool rankp(const vector<Bits>&B,const vector<int>&D,Bits target,int maxmul){
    int n=D.size();assert(n<=MAXCOL);using Row=array<uint8_t,V+MAXCOL>;vector<Row>piv(V);uint8_t used[V]={};bool exact=true;
    for(int j=0;j<n;j++){
        Row a{};each(B[D[j]],[&](int k){a[k]=1;});a[V+j]=1;bool dep=true;
        for(int k=0;k<V;k++)if(a[k]){if(!used[k]){used[k]=1;int f=invp<P>(a[k]);for(int l=k;l<V+n;l++)a[l]=a[l]*f%P;piv[k]=a;dep=false;break;}int f=P-a[k];for(int l=k;l<V+n;l++)a[l]=(a[l]+f*piv[k][l])%P;}
        if(dep&&exact){assert(a[V+j]==1);bool found=false;for(int d=1;d<=maxmul&&!found;d++){int accum[V]={};for(int c=0;c<=j;c++){int v=a[V+c]*d%P;if(v>P/2)v-=P;if(v)each(B[D[c]],[&](int k){accum[k]+=v;});}found=true;for(int x:accum)if(x){found=false;break;}}if(!found)exact=false;}
    }
    Row a{};each(target,[&](int k){a[k]=1;});for(int k=0;k<V;k++)if(a[k]){if(!used[k])return exact;int f=P-a[k];for(int l=k;l<V;l++)a[l]=(a[l]+f*piv[k][l])%P;}return false;
}
int main(int argc,char**argv){
    auto st=chrono::steady_clock::now();Bits T{};auto B=candidates(T);auto G=group(B,T);int N=B.size(),Nw=(N+63)/64,gs=G.size();vector<int>cl(N,N),reps;
    for(int i=0;i<N;i++)if(cl[i]==N){reps.push_back(i);for(auto&g:G)cl[g[i]]=i;}assert(reps.size()==36);cout<<"group "<<gs<<", first orbits "<<reps.size()<<endl;
    vector<uint64_t>adj(size_t(N)*Nw);
#pragma omp parallel for schedule(dynamic)
    for(int i=0;i<N;i++){uint64_t*a=adj.data()+size_t(i)*Nw;for(int j=0;j<N;j++)if(disj(B[i],B[j]))a[j/64]|=1ull<<(j%64);}
    long long sums[7]={};int from=argc>1?atoi(argv[1]):0,to=argc>2?atoi(argv[2]):reps.size();assert(0<=from&&from<to&&to<=(int)reps.size());
    for(int ri=from;ri<to;ri++){
        int i=reps[ri];vector<int>S;for(int g=0;g<gs;g++)if(G[g][i]==i)S.push_back(g);
        vector<int>C;for(int j=0;j<N;j++)if(cl[j]>=i && ((adj[size_t(i)*Nw+j/64]>>(j%64))&1))C.push_back(j);vector<int>rc(N,N),J;
        for(int j:C)if(rc[j]==N){int r=j;for(int g:S)r=min(r,G[g][j]);for(int g:S)rc[G[g][j]]=r;if(r==j)J.push_back(j);}
        long long cnt[7]={};
#pragma omp parallel for schedule(dynamic) reduction(+:cnt[:7])
        for(int ji=0;ji<(int)J.size();ji++){
            int j=J[ji];vector<int>S2;for(int g:S)if(G[g][j]==j)S2.push_back(g);vector<int>D;const uint64_t*a=adj.data()+size_t(i)*Nw,*b=adj.data()+size_t(j)*Nw;
            for(int w=0;w<Nw;w++){uint64_t z=a[w]&b[w];while(z){D.push_back(w*64+__builtin_ctzll(z));z&=z-1;}}
            for(int k:D){
                if(cl[k]<i||rc[k]<j)continue;bool canon=true;for(int g:S2)if(G[g][k]<k){canon=false;break;}if(!canon)continue;
                const uint64_t*c=adj.data()+size_t(k)*Nw;Bits cov{};vector<int>E;
                for(int w=0;w<Nw;w++){uint64_t z=a[w]&b[w]&c[w];while(z){int l=w*64+__builtin_ctzll(z);E.push_back(l);add(cov,B[l]);z&=z-1;}}
                Bits target=T;for(int w=0;w<W;w++)target[w]^=B[i][w]^B[j][w]^B[k][w];
                if(cov!=target){cnt[0]++;continue;}if(rank2(B,E,target)){cnt[1]++;continue;}int r=rank3(B,E,target);if(r){cnt[1+r]++;continue;}if(rankp<5>(B,E,target,1)){cnt[4]++;continue;}if(rankp<251>(B,E,target,125)){cnt[5]++;continue;}
                cnt[6]++;
#pragma omp critical
                cerr<<"UNRESOLVED "<<i<<' '<<j<<' '<<k<<endl;
            }
        }
        for(int j=0;j<7;j++)sums[j]+=cnt[j];cout<<"orbit "<<ri<<" rep "<<i<<" :";for(auto x:cnt)cout<<' '<<x;cout<<endl;
    }
    cout<<"TOTAL (hole, F2, F3 full, F3 lifted, F5, F251, unresolved):";for(auto x:sums)cout<<' '<<x;cout<<"; seconds "<<chrono::duration<double>(chrono::steady_clock::now()-st).count()<<endl;
    if(from==0&&to==36){const long long expected[7]={522237,2150526,6393,8393,540,419,0};for(int i=0;i<7;i++)assert(sums[i]==expected[i]);}
    assert(!sums[6]);cout<<"PASS"<<endl;
}
