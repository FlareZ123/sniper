#include <bits/stdc++.h>
using namespace std;const int N=4096,W=N/64;using B=array<uint64_t,W>;
struct Edge{int x,y;};vector<Edge> clauses[6][6];B compat[6][6][N],bySize[13],all;int pc[N];uint64_t nodes[7];int best=28,sol[6],nfirst=0;uint64_t prunes[7];
int low(const B&b){for(int k=0;k<13;k++)for(int w=0;w<W;w++)if(b[w]&bySize[k][w])return k;return 99;}
int pop(const B&b){int n=0;for(auto w:b)n+=__builtin_popcountll(w);return n;}
void intersect(B& a,const B&b){for(int w=0;w<W;w++)a[w]&=b[w];}
void rec(int depth,int used,int avail,array<B,6>&dom){nodes[depth]++;if(!avail){if(used<best){best=used;cerr<<"found "<<best<<" ";for(int x:sol)cerr<<x<<" ";cerr<<"\n";}return;}int mins[6],lower=0;for(int g=0;g<6;g++)if(avail>>g&1){mins[g]=low(dom[g]);lower+=mins[g];}if(used+lower>=best){prunes[depth]++;return;}
 int pick=-1,ps=INT_MAX;for(int g=0;g<6;g++)if(avail>>g&1){int bound=best-1-used-lower+mins[g];B filter{};for(int k=mins[g];k<=bound&&k<=12;k++)for(int w=0;w<W;w++)filter[w]|=bySize[k][w];intersect(dom[g],filter);int n=pop(dom[g]);if(n<ps){pick=g;ps=n;}}
 avail^=1<<pick;for(int w=0;w<W;w++){uint64_t bits=dom[pick][w];while(bits){int m=64*w+__builtin_ctzll(bits);bits&=bits-1;int cost=pc[m];if(used+cost+lower-mins[pick]>=best)continue;array<B,6> ds=dom;bool ok=true;int lb=0;for(int g=0;g<6;g++)if(avail>>g&1){intersect(ds[g],compat[pick][g][m]);int d=low(ds[g]);if(d==99){ok=false;break;}lb+=d;}if(!ok||used+cost+lb>=best)continue;sol[pick]=m;rec(depth+1,used+cost,avail,ds);}}
}
int main(){for(int m=0;m<N;m++){pc[m]=__builtin_popcount((unsigned)m);bySize[pc[m]][m/64]|=1ull<<(m%64);all[m/64]|=1ull<<(m%64);}int n;cin>>n;for(int i=0;i<n;i++){int a,b,c,d;cin>>a>>b>>c>>d;int x=a/12,y=c/12;assert(a/12==b/12&&c/12==d/12&&x<y);int p=(1<<(a%12))|(1<<(b%12)),q=(1<<(c%12))|(1<<(d%12));clauses[x][y].push_back({p,q});clauses[y][x].push_back({q,p});}
 // Build compatibility as intersections of masks hitting each edge in the other group.
 B hit[12][12]{};for(int i=0;i<12;i++)for(int j=i+1;j<12;j++)for(int m=0;m<N;m++)if((m>>i&1)||(m>>j&1))hit[i][j][m/64]|=1ull<<(m%64);
 for(int g=0;g<6;g++)for(int h=0;h<6;h++)if(g!=h)for(int m=0;m<N;m++){B b=all;for(auto e:clauses[g][h])if(!(m&e.x)){int i=__builtin_ctz((unsigned)e.y),j=__builtin_ctz((unsigned)(e.y&(e.y-1)));intersect(b,hit[i][j]);}compat[g][h][m]=b;}
 cerr<<"built\n";
 // A solution <28 has min group size <=4. Right action of S3 transitive on groups.
 for(int m=0;m<N;m++)if(pc[m]<=4){array<B,6> d{};int sum=pc[m];for(int g=1;g<6;g++){d[g]=compat[0][g][m];for(int k=0;k<pc[m];k++)for(int w=0;w<W;w++)d[g][w]&=~bySize[k][w];sum+=low(d[g]);}if(sum>=best)continue;nfirst++;sol[0]=m;rec(1,pc[m],62,d);if(nfirst%100==0)cerr<<"first "<<nfirst<<" m "<<m<<" nodes "<<nodes[1]<<" "<<nodes[2]<<" "<<nodes[3]<<" "<<nodes[4]<<" "<<nodes[5]<<"\n";}
 cerr<<"best "<<best<<" first "<<nfirst<<" nodes ";for(auto x:nodes)cerr<<x<<" ";cerr<<" prunes ";for(auto x:prunes)cerr<<x<<" ";cerr<<"\n"; assert(best==28);
}
