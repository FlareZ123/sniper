// Exact ten-vertex enumeration. Arguments: maxd mind graph-list.
#include <bits/stdc++.h>
using namespace std; using U=uint64_t; using V=__uint128_t;
int pc(V x){return __builtin_popcountll((U)x)+__builtin_popcountll((U)(x>>64));} int bc(V x){return (U)x?__builtin_ctzll((U)x):64+__builtin_ctzll((U)(x>>64));}
const int N=9, M=10, ECOUNT=56, MAXD=16, FCOUNT=28;
vector<array<int,2>> pairs; int pe[N][N]; vector<array<int,3>> triples; vector<U> triMask; int te[1<<N]; vector<int> tris9;int ti9[1<<M];vector<int> tet9; vector<V> four,byv(N);
long long graphs=0, nodes=0,valid=0, full2=0,fullQ=0, tetcap2=0,tetcapQ=0, tetrank2=0,tetrankQ=0; vector<long long> hist(MAXD+1); U G; int d; vector<int> edges; int gd[N]; V force, optmask; int need;
vector<pair<V,int>> constraints; vector<pair<V,int>> degconst;
int rank2(const vector<V>& cols){ V basis[128]={};int r=0;for(V x:cols)while(x){int h=(x>>64)?64+63-__builtin_clzll((U)(x>>64)):63-__builtin_clzll((U)x);if(basis[h])x^=basis[h];else{basis[h]=x;r++;break;}}return r;}
int rankP(const vector<vector<int>>& cols,int nr,int P){vector<vector<int>> b(nr,vector<int>(nr));int r=0;for(auto v:cols){for(int i=0;i<nr;i++)if(v[i]){if(b[i][i]){long long x=v[i],y=b[i][i];for(int j=i;j<nr;j++){long long z=(y*v[j]-x*b[i][j])%P;v[j]=z<0?z+P:z;}}else{b[i]=v;r++;break;}}}return r;}
void handle(V O){V E=force|O;valid++;
 vector<V> cols2; vector<vector<int>> colsQ;
 for(int j=0;j<(int)triples.size();j++)if(!(E>>j&1)){U v=G&triMask[j];cols2.push_back(v);auto[a,b,c]=triples[j];vector<int>w(pairs.size());if(G>>pe[a][b]&1)w[pe[a][b]]=1;if(G>>pe[a][c]&1)w[pe[a][c]]=1000000006;if(G>>pe[b][c]&1)w[pe[b][c]]=1;colsQ.push_back(w);}
 bool b=rank2(cols2)==d; bool q=b||rankP(colsQ,pairs.size(),1000000007)==d; if(!q)return;fullQ++;full2+=b;
 V missing=0;int ed[M]={};for(int j=0;j<(int)triples.size();j++)if(E>>j&1){auto[a,b,c]=triples[j];int m=(1<<a)|(1<<b)|(1<<c);missing|=(V)1<<ti9[m];ed[a]++;ed[b]++;ed[c]++;}
 for(int k:edges){auto[a,b]=pairs[k];int m=(1<<a)|(1<<b)|(1<<N);missing|=(V)1<<ti9[m];ed[a]++;ed[b]++;ed[N]++;}
 vector<int> cand; int td[M]={};vector<V> tcols;vector<vector<int>> qcols;
 for(int m:tet9){bool ok=true;V col=0;vector<int> qcol(tris9.size());int pos=0;for(int a=0;a<M;a++)if(m>>a&1){int k=ti9[m^(1<<a)];V bit=(V)1<<k;if(missing&bit){ok=false;break;}col|=bit;qcol[k]=(pos++&1)?1000000006:1;}if(ok){cand.push_back(m);tcols.push_back(col);qcols.push_back(qcol);for(int a=0;a<M;a++)if(m>>a&1)td[a]++;}}
 if(cand.size()<FCOUNT)return;for(int a=0;a<M;a++)if(td[a]<FCOUNT-ed[a])return;tetcapQ++;tetcap2+=b;
 bool b2=b&&rank2(tcols)>=FCOUNT;bool q2=b2||rankP(qcols,tris9.size(),1000000007)>=FCOUNT;if(!q2)return;tetrankQ++;tetrank2+=b2;
 cout<<G<<" "<<(U)(E>>64)<<" "<<(U)E<<" "<<b2<<" "<<cand.size()<<"\n";cout.flush();
}
void dfs(V S,V U0){nodes++;
 while(true){int cnt=pc(S),left=pc(U0);if(cnt>need||cnt+left<need)return;if(cnt==need){U0=0;}else if(cnt+left==need){S|=U0;U0=0;}
 V in=0,out=0;
 for(auto [mask,f]:constraints){int c=f+pc(S&mask);if(c>=2)continue;V rem=U0&mask;int a=pc(rem);if(c==1){if(a==0)return;if(a==1)in|=rem;}else if(a==1)out|=rem;}
 for(auto [mask,k]:degconst){int rem=k-pc(S&mask);if(rem<=0)continue;V a=U0&mask;int n=pc(a);if(n<rem)return;if(n==rem)in|=a;}
 if(in&out)return;if(!(in|out))break;S|=in;U0&=~(in|out);
 }
 if(!U0){if(pc(S)==need)handle(S);return;}
 int score[128]={};for(auto [mask,f]:constraints){int c=f+pc(S&mask);if(c>=2)continue;V m=U0&mask;int w=(c==1?10:4)-pc(m);while(m){int i=bc(m);score[i]+=w;m&=m-1;}}
 for(auto[mask,k]:degconst)if(pc(S&mask)<k){V m=U0&mask;while(m){int i=bc(m);score[i]++;m&=m-1;}}
 int best=bc(U0);for(V m=U0;m;m&=m-1){int i=bc(m);if(score[i]>score[best])best=i;}V bit=(V)1<<best;dfs(S|bit,U0^bit);dfs(S,U0^bit);
}
void process(){force=optmask=0;for(int j=0;j<(int)triples.size();j++){int t=pc(G&triMask[j]);if(t==1)force|=(V)1<<j;if(t>=2)optmask|=(V)1<<j;}
 need=ECOUNT-d-pc(force);if(need<0||need>pc(optmask))return;fill(gd,gd+N,0);for(int k:edges){gd[pairs[k][0]]++;gd[pairs[k][1]]++;}
 constraints.clear();degconst.clear();for(V f:four){int a=pc(f&force);if(a<2)constraints.push_back({f&optmask,a});}
 for(int a=0;a<N;a++){int k=d-gd[a]-pc(force&byv[a]);if(k>0)degconst.push_back({optmask&byv[a],k});}
 dfs(0,optmask);
}
int main(int argc,char**argv){
 if(argc!=4){cerr<<"usage: nonpure maxd mind graph-list\n";return 1;}int maxd=atoi(argv[1]),mind=atoi(argv[2]);
 for(int i=0;i<N;i++)for(int j=i+1;j<N;j++){pe[i][j]=pe[j][i]=pairs.size();pairs.push_back({i,j});}
 for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)for(int k=j+1;k<N;k++){te[(1<<i)|(1<<j)|(1<<k)]=triples.size();triples.push_back({i,j,k});triMask.push_back((1ULL<<pe[i][j])|(1ULL<<pe[i][k])|(1ULL<<pe[j][k]));}
 for(int m=0;m<1<<N;m++){if(pc(m)==4){V f=0;for(int v=0;v<N;v++)if(m>>v&1)f|=(V)1<<te[m^(1<<v)];four.push_back(f);}if(pc(m)==3)for(int v=0;v<N;v++)if(m>>v&1)byv[v]|=(V)1<<te[m];}
 for(int m=0;m<1<<M;m++){if(pc(m)==3){ti9[m]=tris9.size();tris9.push_back(m);}if(pc(m)==4)tet9.push_back(m);}
 ifstream in(argv[3]);if(!in){cerr<<"need graph list as arg3\n";return 1;}
 while(in>>G){d=pc(G);if(d>maxd||d<mind)continue;graphs++;hist[d]++;edges.clear();for(int j=0;j<36;j++)if(G>>j&1)edges.push_back(j);process();
 if(graphs%5000==0)cerr<<"progress "<<graphs<<" G="<<G<<" nodes="<<nodes<<" valid="<<valid<<" full2="<<full2<<" fullQ="<<fullQ<<" tetcap="<<tetcapQ<<" tetrank="<<tetrankQ<<"\n";
 }
 cerr<<"FINAL graphs="<<graphs<<" nodes="<<nodes<<" valid="<<valid<<" full2="<<full2<<" fullQ="<<fullQ<<" tetcap2="<<tetcap2<<" tetcapQ="<<tetcapQ<<" tetrank2="<<tetrank2<<" tetrankQ="<<tetrankQ<<"\n";for(int i=1;i<=MAXD;i++)cerr<<i<<":"<<hist[i]<<" ";cerr<<"\n";
}
