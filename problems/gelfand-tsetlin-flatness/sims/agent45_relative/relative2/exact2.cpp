#define main rel2_main
#include "rel2.cpp"
#undef main
#include <map>
// Track exact dependencies in the projected basis, separately for each sector.
struct KRank{int m,c,k=0;vector<int> idx;vector<vector<W>> rows,comb;KRank(int m,int c):m(m),c(c),rows(m),comb(m){}
    vector<int> insert(vector<W> v,int index){int j=idx.size();idx.push_back(index);vector<W> b((c+63)/64);b[j/64]=W(1)<<(j%64);int h=(m+63)/64-1;while(h>=0){W x=v[h];if(!x){h--;continue;}int p=64*h+63-__builtin_clzll(x);assert(p<m);if(rows[p].empty()){v.resize(h+1);rows[p]=move(v);comb[p]=move(b);k++;return{};}addcopy(rows[p].data(),v.data(),h+1);addcopy(comb[p].data(),b.data(),b.size());}vector<int> dep;for(int i=0;i<(int)idx.size();i++)if(b[i/64]>>(i%64)&1)dep.push_back(idx[i]);assert(!dep.empty());return dep;}
};
void extract(string dir,int n,int P,vector<int> seeds,string out){Plan q(dir,n+2);int dim=P*seeds.size();vector<KRank> rank;for(int c:q.count)rank.emplace_back(dim,c);vector<ifstream> files;for(int z:seeds){files.emplace_back(dir+"/proj"+to_string(z)+".bin",ios::binary);assert(files.back());}vector<W>line(dim/64);vector<pair<int,vector<int>>> deps;int i=0;for(auto&e:q.v){for(int j=0;j<(int)seeds.size();j++){files[j].read((char*)(line.data()+j*P/64),size_t(P/64)*sizeof(W));assert(files[j]);}auto v=rank[e.s].insert(line,i++);if(!v.empty())deps.emplace_back(e.s,move(v));}ofstream f(out);f<<deps.size()<<"\n";for(auto&[s,v]:deps){f<<s<<" "<<v.size();for(int x:v)f<<" "<<x;f<<"\n";}int ranktot=0;for(int s=0;s<q.ns;s++){ranktot+=rank[s].k;if(rank[s].k!=q.count[s])cout<<"KERNEL "<<q.word[s]<<" "<<q.count[s]-rank[s].k<<"\n";}cout<<"PROJECTED RANK "<<ranktot<<" dependencies="<<deps.size()<<endl;assert(ranktot+deps.size()==q.nout);}
// Top-level parallel permutation translation by a transposition.
void translateT(int n,int i,int j,const W*a,W*b){if(i==j){copy(a,a+fact[n],b);return;}int m=fact[n-1];
    #pragma omp parallel for schedule(static)
    for(int k=0;k<n;k++){auto[kp,u,v]=splitT(n,i,j,k);auto*dst=b+size_t(k)*m;fill(dst,dst+m,0);addT(n-1,u,v,a+size_t(kp)*m,dst);}}
struct SmallRank{W piv[64]{};int rank=0;void insert(W x){while(x){int i=63-__builtin_clzll(x);if(!piv[i]){piv[i]=x;rank++;return;}x^=piv[i];}}};
struct Rel{int s;vector<int> idx;};
void exact(string dir,int n,string file){Plan p(dir,n+1),q(dir,n+2);int N=fact[n];ifstream f(file);int k;f>>k;assert(f);map<pair<int,int>,vector<Rel>> groups;for(int i=0;i<k;i++){Rel v;int sz;f>>v.s>>sz;v.idx.resize(sz);for(int&x:v.idx)f>>x;auto e=q.v[v.idx[0]],e1=p.v[e.parent];groups[{e1.r,e.r}].push_back(move(v));}assert(f);int grand=0;
    for(auto&[rs,rels]:groups){auto[r,s]=rs;int m=rels.size();assert(m<=64);cout<<"GROUP residues="<<r<<s<<" k="<<m<<endl;int A=0,B=0;
        struct Term{int a,b,idx;W mask;};vector<Term> terms;
        map<int,W> secmask;
        for(int i=0;i<m;i++){secmask[rels[i].s]|=W(1)<<i;for(int j:rels[i].idx){auto e=q.v[j],e1=p.v[e.parent];assert(e.s==rels[i].s&&e1.r==r&&e.r==s);A=max(A,e1.a);B=max(B,e.a);terms.push_back({e1.a,e.a,e1.parent,W(1)<<i});}}
        int K=(A+1)*(B+1);vector<map<int,W>> t(K);for(auto&e:terms)t[e.b*(A+1)+e.a][e.idx]^=e.mask;vector<vector<W>> D(K);for(int i=0;i<K;i++)if(!t[i].empty())D[i].resize(N);
        int G=(p.nparent+63)/64;vector<vector<pair<int,array<W,64>>>> batches(G);for(int u=0;u<K;u++){map<int,array<W,64>> tmp;for(auto[idx,mask]:t[u])tmp[idx/64][idx%64]^=mask;for(auto&[batch,tab]:tmp)batches[batch].push_back({u,tab});}
        ifstream left(path(dir,n),ios::binary);assert(left);vector<W>a(N);double start=omp_get_wtime();for(int g=0;g<G;g++){if(batches[g].empty()){left.seekg(size_t(N)*sizeof(W),ios::cur);continue;}left.read((char*)a.data(),size_t(N)*sizeof(W));assert(left);for(auto&[u,tab]:batches[g]){vector<int> chunks;W lookup[8][256]{};for(int j=0;j<8;j++){bool nonzero=false;for(int b=0;b<8;b++)nonzero|=tab[8*j+b]!=0;if(!nonzero)continue;chunks.push_back(j);for(int x=1;x<256;x++){int bit=__builtin_ctz(x);lookup[j][x]=lookup[j][x&(x-1)]^tab[8*j+bit];}}
            #pragma omp parallel for schedule(static)
            for(int i=0;i<N;i++){W x=0;for(int j:chunks)x^=lookup[j][(a[i]>>(8*j))&255];D[u][i]^=x;}}}cout<<"PREPARED terms="<<terms.size()<<" exponent_grid="<<A+1<<"x"<<B+1<<" sec="<<omp_get_wtime()-start<<endl;
        vector<W>x(N),z(N),tmp(N),v(N),w(N),orig(N);map<int,SmallRank> ranks;for(auto [sector,mask]:secmask)ranks[sector]=SmallRank{};int cnt=0,rank=0;
        auto dot=[&](vector<W>&v,int j,int residue){mult(n,j,v.data(),tmp.data());if(residue)addcopy(v.data(),tmp.data(),N);v.swap(tmp);};
        auto projector=[&](vector<W>&v,int j,int residue){CRT crt(j);int exp=1;while(exp<max(crt.m[0],crt.m[1]))exp*=2;if(!residue)orig=v;for(int i=0;i<exp;i++){mult(n,j,v.data(),tmp.data());v.swap(tmp);}if(!residue)addcopy(orig.data(),v.data(),N);};
        for(int k1=0;k1<n&&rank<m;k1++)for(int k2=0;k2<n-1&&rank<m;k2++){fill(z.begin(),z.end(),0);bool zinit=false;for(int b=B;b>=0;b--){if(zinit)dot(z,n-1,s);fill(x.begin(),x.end(),0);bool xinit=false;for(int aa=A;aa>=0;aa--){if(xinit)dot(x,n,r);auto&d=D[b*(A+1)+aa];if(d.empty())continue;translateT(n,k1,n-1,d.data(),v.data());translateT(n,k2,n-2,v.data(),w.data());addcopy(w.data(),x.data(),N);xinit=true;}if(xinit){addcopy(x.data(),z.data(),N);zinit=true;}}projector(z,n,r);projector(z,n-1,s);for(W x:z)if(x)for(auto[sector,mask]:secmask)ranks[sector].insert(x&mask);rank=0;for(auto&[sector,rr]:ranks)rank+=rr.rank;cnt++;if(cnt%10==0||rank==m)cout<<"EXACT reps="<<cnt<<"/"<<n*(n-1)<<" rank="<<rank<<"/"<<m<<" sec="<<omp_get_wtime()-start<<endl;}
        for(auto[sector,mask]:secmask)cout<<"EXACT SECTOR "<<q.word[sector]<<" additional="<<ranks[sector].rank<<" remaining="<<__builtin_popcountll(mask)-ranks[sector].rank<<endl;cout<<"GROUP DONE reps="<<cnt<<" rank="<<rank<<"/"<<m<<endl;assert(cnt==n*(n-1)||rank==m);grand+=rank;
    }cout<<"EXACT ADDITIONAL RANK "<<grand<<"/"<<k<<" actual kernel="<<k-grand<<endl;}
int main(int argc,char**argv){assert(argc>=5);string cmd=argv[1],dir=argv[3];int n=atoi(argv[2]);prepare();if(cmd=="extract"){assert(argc>=7);int P=atoi(argv[4]);vector<int>seeds;for(int i=6;i<argc;i++)seeds.push_back(atoi(argv[i]));extract(dir,n,P,seeds,argv[5]);}else if(cmd=="exact"){assert(argc==5);exact(dir,n,argv[4]);}else assert(false);}
