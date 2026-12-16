// Exact nine-vertex dual enumeration; output candidates on stdout.
#include <bits/stdc++.h>
using namespace std; using U=uint64_t; using V=__uint128_t;
int pc(U x){return __builtin_popcountll(x);} int bc(U x){return __builtin_ctzll(x);}
const int N=8, M=9, ECOUNT=35, MAXD=11, FCOUNT=21;
vector<array<int,2>> pairs; int pe[N][N]; vector<array<int,3>> triples; vector<int> triMask; int te[1<<N]; vector<int> tris9;int ti9[1<<M];vector<int> tet9; vector<U> four,byv(N); vector<array<unsigned char,28>> emaps;
long long graphs=0, nodes=0,valid=0, full2=0,fullQ=0, tetcap2=0,tetcapQ=0, tetrank2=0,tetrankQ=0; vector<long long> hist(MAXD+1); int G,d; vector<int> edges; int gd[N]; U force, optmask; int need;
vector<pair<U,int>> constraints; vector<pair<U,int>> degconst;
int rank2(const vector<V>& cols){ V basis[128]={};int r=0;for(V x:cols)while(x){int h=(x>>64)?64+63-__builtin_clzll((U)(x>>64)):63-__builtin_clzll((U)x);if(basis[h])x^=basis[h];else{basis[h]=x;r++;break;}}return r;}
int rankP(const vector<vector<int>>& cols,int nr,int P){vector<vector<int>> b(nr,vector<int>(nr));int r=0;for(auto v:cols){for(int i=0;i<nr;i++)if(v[i]){if(b[i][i]){long long x=v[i],y=b[i][i];for(int j=i;j<nr;j++){long long z=(y*v[j]-x*b[i][j])%P;v[j]=z<0?z+P:z;}}else{b[i]=v;r++;break;}}}return r;}
void handle(U O){U E=force|O;valid++;
 vector<V> cols2; vector<vector<int>> colsQ;
 for(int j=0;j<(int)triples.size();j++)if(!(E>>j&1)){int v=G&triMask[j];cols2.push_back(v);auto[a,b,c]=triples[j];vector<int>w(pairs.size());if(G>>pe[a][b]&1)w[pe[a][b]]=1;if(G>>pe[a][c]&1)w[pe[a][c]]=1008;if(G>>pe[b][c]&1)w[pe[b][c]]=1;colsQ.push_back(w);}
 bool b=rank2(cols2)==d; bool q=b||rankP(colsQ,pairs.size(),1009)==d; if(!q)return;fullQ++;full2+=b;
 V missing=0;int ed[M]={};for(int j=0;j<(int)triples.size();j++)if(E>>j&1){auto[a,b,c]=triples[j];int m=(1<<a)|(1<<b)|(1<<c);missing|=(V)1<<ti9[m];ed[a]++;ed[b]++;ed[c]++;}
 for(int k:edges){auto[a,b]=pairs[k];int m=(1<<a)|(1<<b)|(1<<N);missing|=(V)1<<ti9[m];ed[a]++;ed[b]++;ed[N]++;}
 vector<int> cand; int td[M]={};vector<V> tcols;vector<vector<int>> qcols;
 for(int m:tet9){bool ok=true;V col=0;vector<int> qcol(tris9.size());int pos=0;for(int a=0;a<M;a++)if(m>>a&1){int k=ti9[m^(1<<a)];V bit=(V)1<<k;if(missing&bit){ok=false;break;}col|=bit;qcol[k]=(pos++&1)?1000000006:1;}if(ok){cand.push_back(m);tcols.push_back(col);qcols.push_back(qcol);for(int a=0;a<M;a++)if(m>>a&1)td[a]++;}}
 if(cand.size()<FCOUNT)return;for(int a=0;a<M;a++)if(td[a]<FCOUNT-ed[a])return;tetcapQ++;tetcap2+=b;
 bool b2=b&&rank2(tcols)>=FCOUNT;bool q2=b2||rankP(qcols,tris9.size(),1000000007)>=FCOUNT;if(!q2)return;tetrankQ++;tetrank2+=b2;
 cout<<G<<" "<<E<<" "<<b2<<" "<<cand.size()<<"\n";cout.flush();
}
void dfs(U S,U U0){nodes++;
 while(true){int cnt=pc(S),left=pc(U0);if(cnt>need||cnt+left<need)return;if(cnt==need){U0=0;}else if(cnt+left==need){S|=U0;U0=0;}
 U in=0,out=0;
 for(auto [mask,f]:constraints){int c=f+pc(S&mask);if(c>=2)continue;U rem=U0&mask;int a=pc(rem);if(c==1){if(a==0)return;if(a==1)in|=rem;}else if(a==1)out|=rem;}
 for(auto [mask,k]:degconst){int rem=k-pc(S&mask);if(rem<=0)continue;U a=U0&mask;int n=pc(a);if(n<rem)return;if(n==rem)in|=a;}
 if(in&out)return;if(!(in|out))break;S|=in;U0&=~(in|out);
 }
 if(!U0){if(pc(S)==need)handle(S);return;}
 int score[64]={};for(auto [mask,f]:constraints){int c=f+pc(S&mask);if(c>=2)continue;U m=U0&mask;int w=(c==1?10:4)-pc(m);while(m){int i=bc(m);score[i]+=w;m&=m-1;}}
 for(auto[mask,k]:degconst)if(pc(S&mask)<k){U m=U0&mask;while(m){int i=bc(m);score[i]++;m&=m-1;}}
 int best=bc(U0);for(U m=U0;m;m&=m-1){int i=bc(m);if(score[i]>score[best])best=i;}U bit=1ULL<<best;dfs(S|bit,U0^bit);dfs(S,U0^bit);
}
void process(){force=optmask=0;for(int j=0;j<(int)triples.size();j++){int t=pc(G&triMask[j]);if(t==1)force|=1ULL<<j;if(t>=2)optmask|=1ULL<<j;}
 need=ECOUNT-d-pc(force);if(need<0||need>pc(optmask))return;fill(gd,gd+N,0);for(int k:edges){gd[pairs[k][0]]++;gd[pairs[k][1]]++;}
 constraints.clear();degconst.clear();for(U f:four){int a=pc(f&force);if(a<2)constraints.push_back({f&optmask,a});}
 for(int a=0;a<N;a++){int k=d-gd[a]-pc(force&byv[a]);if(k>0)degconst.push_back({optmask&byv[a],k});}
 dfs(0,optmask);
}
int main(int argc,char**argv){
 int maxd=argc>1?atoi(argv[1]):MAXD,mind=argc>2?atoi(argv[2]):1;
 for(int i=0;i<N;i++)for(int j=i+1;j<N;j++){pe[i][j]=pe[j][i]=pairs.size();pairs.push_back({i,j});}
 for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)for(int k=j+1;k<N;k++){te[(1<<i)|(1<<j)|(1<<k)]=triples.size();triples.push_back({i,j,k});triMask.push_back((1<<pe[i][j])|(1<<pe[i][k])|(1<<pe[j][k]));}
 for(int m=0;m<1<<N;m++){if(pc(m)==4){U f=0;for(int v=0;v<N;v++)if(m>>v&1)f|=1ULL<<te[m^(1<<v)];four.push_back(f);}if(pc(m)==3)for(int v=0;v<N;v++)if(m>>v&1)byv[v]|=1ULL<<te[m];}
 for(int m=0;m<1<<M;m++){if(pc(m)==3){ti9[m]=tris9.size();tris9.push_back(m);}if(pc(m)==4)tet9.push_back(m);}
 array<int,N> p; iota(p.begin(),p.end(),0);do{array<unsigned char,28>a;for(int i=0;i<28;i++)a[i]=pe[p[pairs[i][0]]][p[pairs[i][1]]];emaps.push_back(a);}while(next_permutation(p.begin(),p.end()));
 vector<U> seen((1ULL<<28)/64);
 for(G=1;G<1<<28;G++){
 d=pc(G);if(d>maxd||d<mind||((seen[G>>6]>>(G&63))&1))continue;
 graphs++;hist[d]++;edges.clear();for(int j=0;j<28;j++)if(G>>j&1)edges.push_back(j);for(auto&a:emaps){int H=0;for(int e:edges)H|=1<<a[e];seen[H>>6]|=1ULL<<(H&63);}process();
 if(graphs%500==0)cerr<<"progress "<<graphs<<" G="<<G<<" nodes="<<nodes<<" valid="<<valid<<" full2="<<full2<<" fullQ="<<fullQ<<" tetcap="<<tetcapQ<<" tetrank="<<tetrankQ<<"\n";
 }
 cerr<<"FINAL graphs="<<graphs<<" nodes="<<nodes<<" valid="<<valid<<" full2="<<full2<<" fullQ="<<fullQ<<" tetcap2="<<tetcap2<<" tetcapQ="<<tetcapQ<<" tetrank2="<<tetrank2<<" tetrankQ="<<tetrankQ<<"\n";for(int i=1;i<=MAXD;i++)cerr<<i<<":"<<hist[i]<<" ";cerr<<"\n";
 if(maxd==MAXD&&mind==1){assert(graphs==2480&&valid==8116&&full2==0&&fullQ==35);assert(tetcapQ==12&&tetrankQ==12&&tetrank2==0);}
}
