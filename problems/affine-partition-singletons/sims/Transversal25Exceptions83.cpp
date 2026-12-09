#define main rankmain
#include "Transversal25_83.cpp"
#undef main
#include <cstdint>
using Mask=__uint128_t;
int pc(Mask x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
int first(Mask x){auto lo=(uint64_t)x;return lo?__builtin_ctzll(lo):64+__builtin_ctzll((uint64_t)(x>>64));}
Mask bit(int i){return (Mask)1<<i;}
using Triple=array<int,3>;
vector<Triple> triples,baseTriples,firstTriples;
Triple canon(Triple a){Triple best={11,11,11};for(int c=0;c<11;c++){Triple b;for(int i=0;i<3;i++)b[i]=mod(a[i]+c);sort(b.begin(),b.end());best=min(best,b);}return best;}
Triple scaleCanon(Triple a){Triple best={11,11,11};for(int c=1;c<11;c++){Triple b;for(int i=0;i<3;i++)b[i]=mod(a[i]*c);best=min(best,canon(b));}return best;}
long long grids=0,nodes=0,leaves=0,collisionNodes=0;int maxLeaf=0; bool found=false;
array<Mask,81> conflicts;
array<array<Mask,11>,7> masks;
array<Exp,81> pts;
// Exact branch on an intersecting pair. No false negatives; skip if no conflicts.
bool independent(Mask M){collisionNodes++;if(pc(M)<25)return false;int u=-1,best=0;for(Mask m=M;m;m&=m-1){int i=first(m),k=pc(conflicts[i]&M);if(k>best){best=k;u=i;}}if(!best)return true;int v=first(conflicts[u]&M);return independent(M^bit(u))||independent(M^bit(v));}
void dfs(Mask M,int remaining){nodes++;if(pc(M)<25)return;if(!remaining){leaves++;maxLeaf=max(maxLeaf,pc(M));if(independent(M))found=true;return;}int best=-1,cap=82;array<int,11> counts;for(int j=0;j<7;j++)if(remaining>>j&1){array<int,11> c;for(int k=0;k<11;k++)c[k]=pc(M&masks[j][k]);auto x=c;sort(x.begin(),x.end(),greater<int>());int top=x[0]+x[1]+x[2];if(top<25)return;if(top<cap){cap=top;best=j;counts=c;}}if(cap==(int)pc(M)){dfs(M,remaining^(1<<best));return;}for(auto t:triples){if(counts[t[0]]+counts[t[1]]+counts[t[2]]<25)continue;dfs(M&(masks[best][t[0]]|masks[best][t[1]]|masks[best][t[2]]),remaining^(1<<best));if(found)return;}}
int run(Perm s){array<Exp,11> forms;for(int i=0;i<11;i++)forms[i]={1,i,s[i],mod(i*s[i])};int bestScore=-1;Mat bestInv;array<int,4> bestB;vector<Exp> bestRest;
 for(int i=0;i<8;i++)for(int j=i+1;j<9;j++)for(int k=j+1;k<10;k++)for(int l=k+1;l<11;l++){
 array<int,4> ids={i,j,k,l};Mat m(4,Vec(8));for(int a=0;a<4;a++){for(int b=0;b<4;b++)m[a][b]=forms[ids[a]][b];m[a][4+a]=1;}
 // RREF on first 4 columns while applying operations to augmented columns.
 int row=0;for(int col=0;col<4;col++){int r=row;while(r<4&&!m[r][col])r++;if(r==4)break;swap(m[r],m[row]);int iv=inv(m[row][col]);for(int b=0;b<8;b++)m[row][b]=mod(m[row][b]*iv);for(int a=0;a<4;a++)if(a!=row){int z=m[a][col];for(int b=0;b<8;b++)m[a][b]=mod(m[a][b]-z*m[row][b]);}row++;}if(row<4)continue;Mat mi(4,Vec(4));for(int a=0;a<4;a++)for(int b=0;b<4;b++)mi[a][b]=m[a][b+4];vector<Exp> rest;int score=0;for(int t=0;t<11;t++)if(find(ids.begin(),ids.end(),t)==ids.end()){Exp e={};int support=0;for(int b=0;b<4;b++){for(int a=0;a<4;a++)e[b]=mod(e[b]+forms[t][a]*mi[a][b]);support+=e[b]!=0;}score+=support*support;rest.push_back(e);}if(score>bestScore){bestScore=score;bestInv=mi;bestB=ids;bestRest=rest;}}
 if(bestScore<0)return -1;
 for(auto A:firstTriples)for(auto B:baseTriples)for(auto C:baseTriples)for(auto D:baseTriples){grids++;for(auto &m:masks)m.fill(0);int n=0;for(int a:A)for(int b:B)for(int c:C)for(int d:D){Exp e={a,b,c,d};for(int j=0;j<7;j++){int z=0;for(int k=0;k<4;k++)z+=bestRest[j][k]*e[k];masks[j][mod(z)]|=bit(n);}Exp x={};for(int j=0;j<4;j++)for(int k=0;k<4;k++)x[j]=mod(x[j]+bestInv[j][k]*e[k]);pts[n++]=x;}
 // Lazily compute conflict matrix only if all strip restrictions survive? For now do once per grid.
 // coordinates x=(a_x,b_x,a_y,b_y); intersection iff slope diff nonzero and det zero.
 conflicts.fill(0);for(int i=0;i<81;i++)for(int j=0;j<i;j++){Exp d;for(int k=0;k<4;k++)d[k]=mod(pts[i][k]-pts[j][k]);if((d[1]||d[3])&&mod(d[0]*d[3]-d[1]*d[2])==0){conflicts[i]|=bit(j);conflicts[j]|=bit(i);}}
 dfs((bit(81)-1),127);if(found){cerr<<"FOUND grid\n";return 1;}}
 return 0;
}
int main(){for(int a=0;a<11;a++)for(int b=a+1;b<11;b++)for(int c=b+1;c<11;c++){Triple t={a,b,c};triples.push_back(t);if(canon(t)==t){baseTriples.push_back(t);if(scaleCanon(t)==t)firstTriples.push_back(t);}}cerr<<"translation classes "<<baseTriples.size()<<" affine classes "<<firstTriples.size()<<"\n";int index=0;string tag,ss,maxword;int a,b,c,d,m;while(cin>>tag>>ss>>a>>b>>c>>d>>maxword>>m){if(tag!="EX")abort();Perm s;int pos=0;for(int i=0;i<11;i++){size_t e=ss.find(',',pos);s[i]=stoi(ss.substr(pos,e-pos));pos=e+1;}auto oldg=grids,oldn=nodes,oldl=leaves;int result=run(s);cerr<<++index<<" result "<<result<<" grids "<<grids-oldg<<" nodes "<<nodes-oldn<<" leaves "<<leaves-oldl<<" maxleaf "<<maxLeaf<<"\n";if(result==1)return 1;}cerr<<"TOTAL grids="<<grids<<" nodes="<<nodes<<" leaves="<<leaves<<" collisionNodes="<<collisionNodes<<" maxLeaf="<<maxLeaf<<"\n";}
