#define main rankmain25
#include "Transversal25_83.cpp"
#undef main
#include <cstdint>
using Mask=__uint128_t;
int pc(Mask x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
Mask bit(int i){return (Mask)1<<i;}
using Triple=array<int,3>;
vector<Triple> triples,baseTriples,firstTriples;
Triple canon(Triple a){Triple best={11,11,11};for(int c=0;c<11;c++){Triple b;for(int i=0;i<3;i++)b[i]=mod(a[i]+c);sort(b.begin(),b.end());best=min(best,b);}return best;}
Triple scaleCanon(Triple a){Triple best={11,11,11};for(int c=1;c<11;c++){Triple b;for(int i=0;i<3;i++)b[i]=mod(a[i]*c);best=min(best,canon(b));}return best;}
array<int,4> check27(const Perm&s){Mat M3,M4,M2a,M3a;for(int t=2;t<11;t++){Exp a={1,t,s[t],mod(t*s[t])};auto c=power(a,3),b=power(a,2),z=power(a,1);M3.push_back(c);for(int j=0;j<4;j++){M4.push_back(mulvar(c,3,j));M3a.push_back(mulvar(b,2,j));M2a.push_back(mulvar(z,1,j));}}
 auto r3=rr(M3),r4=rr(tr(M4));int n3=r3.piv.size(),n4=r4.piv.size();if(n3!=9||n4!=34)return {n3,n4,-1,-1};Mat M5;for(auto v:M4)for(int j=0;j<4;j++)M5.push_back(mulvar(v,4,j));assert(rr(M5).piv.size()==56);auto N3=nullspace(r3,20),N4=nullspace(r4,36);Mat A,B;for(auto v:N4){for(auto w:N3){Vec row(9);for(int i=0;i<9;i++)for(int j=0;j<4;j++)for(int k=0;k<20;k++)row[i]=mod(row[i]+v[i*4+j]*M3a[i*4+j][k]*w[k]);A.push_back(row);}for(int k=0;k<10;k++){Vec row(9);for(int i=0;i<9;i++)for(int j=0;j<4;j++)row[i]=mod(row[i]+v[i*4+j]*M2a[i*4+j][k]);B.push_back(row);}}
 return {n3,n4,9-(int)rr(A).piv.size(),9-(int)rr(B).piv.size()};}
long long grids=0,nodes=0,leaves=0;int maxLeaf=0; array<array<Mask,11>,5> masks;bool found=false;
void dfs(Mask M,int remaining){nodes++;if(pc(M)<27)return;if(!remaining){leaves++;maxLeaf=max(maxLeaf,pc(M));found=true;return;}int best=-1,cap=82;array<int,11> counts;for(int j=0;j<5;j++)if(remaining>>j&1){array<int,11> c;for(int k=0;k<11;k++)c[k]=pc(M&masks[j][k]);auto x=c;sort(x.begin(),x.end(),greater<int>());int top=x[0]+x[1]+x[2];if(top<27)return;if(top<cap){cap=top;best=j;counts=c;}}if(cap==(int)pc(M)){dfs(M,remaining^(1<<best));return;}for(auto t:triples){if(counts[t[0]]+counts[t[1]]+counts[t[2]]<27)continue;dfs(M&(masks[best][t[0]]|masks[best][t[1]]|masks[best][t[2]]),remaining^(1<<best));if(found)return;}}
int run(Perm s){array<Exp,11> forms;for(int i=2;i<11;i++)forms[i]={1,i,s[i],mod(i*s[i])};int bestScore=-1;vector<Exp> bestRest;
 for(int i=2;i<8;i++)for(int j=i+1;j<9;j++)for(int k=j+1;k<10;k++)for(int l=k+1;l<11;l++){
 array<int,4> ids={i,j,k,l};Mat m(4,Vec(8));for(int a=0;a<4;a++){for(int b=0;b<4;b++)m[a][b]=forms[ids[a]][b];m[a][4+a]=1;}
 int row=0;for(int col=0;col<4;col++){int r=row;while(r<4&&!m[r][col])r++;if(r==4)break;swap(m[r],m[row]);int iv=inv(m[row][col]);for(int b=0;b<8;b++)m[row][b]=mod(m[row][b]*iv);for(int a=0;a<4;a++)if(a!=row){int z=m[a][col];for(int b=0;b<8;b++)m[a][b]=mod(m[a][b]-z*m[row][b]);}row++;}if(row<4)continue;Mat mi(4,Vec(4));for(int a=0;a<4;a++)for(int b=0;b<4;b++)mi[a][b]=m[a][b+4];vector<Exp> rest;int score=0;for(int t=2;t<11;t++)if(find(ids.begin(),ids.end(),t)==ids.end()){Exp e={};int support=0;for(int b=0;b<4;b++){for(int a=0;a<4;a++)e[b]=mod(e[b]+forms[t][a]*mi[a][b]);support+=e[b]!=0;}score+=support*support;rest.push_back(e);}if(score>bestScore){bestScore=score;bestRest=rest;}}
 if(bestScore<0)return -1;
 for(auto A:firstTriples)for(auto B:baseTriples)for(auto C:baseTriples)for(auto D:baseTriples){grids++;for(auto &m:masks)m.fill(0);int n=0;for(int a:A)for(int b:B)for(int c:C)for(int d:D){for(int j=0;j<5;j++){auto e=bestRest[j];int z=e[0]*a+e[1]*b+e[2]*c+e[3]*d;masks[j][mod(z)]|=bit(n);}n++;}dfs((bit(81)-1),31);if(found){cerr<<"FOUND grid\n";return 1;}}
 return 0;
}
int main(int argc,char**argv){for(int d=0;d<=5;d++)for(int a=0;a<=d;a++)for(int b=0;b<=d-a;b++)for(int c=0;c<=d-a-b;c++){Exp e={a,b,c,d-a-b-c};idx[d][e]=mon[d].size();mon[d].push_back(e);}for(int a=0;a<11;a++)for(int b=a+1;b<11;b++)for(int c=b+1;c<11;c++){Triple t={a,b,c};triples.push_back(t);if(canon(t)==t){baseTriples.push_back(t);if(scaleCanon(t)==t)firstTriples.push_back(t);}}
 if(argc==1){auto mob=[](int t,int k){switch(k){case 0:return t;case 1:return mod(1-t);case 2:return inv(t);case 3:return inv(mod(1-t));case 4:return mod(t*inv(mod(t-1)));default:return mod((t-1)*inv(t));}};Perm s; iota(s.begin(),s.end(),0);set<Perm> seen;map<array<int,4>,int> counts;int reps=0;do{if(seen.count(s))continue;reps++;for(int it=0;it<6;it++)for(int is=0;is<6;is++){Perm z{};z[1]=1;for(int t=2;t<11;t++)z[t]=mob(s[mob(t,it)],is);seen.insert(z);}auto q=check27(s);counts[q]++;if(q!=array<int,4>{9,34,4,0}){for(int x:s)cout<<x<<" ";cout<<"\n";}}while(next_permutation(s.begin()+2,s.end()));cerr<<"reps="<<reps<<" seen="<<seen.size()<<"\n";for(auto [k,v]:counts){for(int x:k)cerr<<x<<" ";cerr<<": "<<v<<"\n";}}
 else{int index=0,skips=0,surv=0;Perm s;while(cin>>s[0]){for(int i=1;i<11;i++)cin>>s[i];found=false;int result=run(s);skips+=result<0;surv+=result>0;index++;if(result>0){for(int x:s)cout<<x<<" ";cout<<"\n";}if(index%100==0)cerr<<index<<" grids "<<grids<<" nodes "<<nodes<<" surv "<<surv<<"\n";}cerr<<"TOTAL reps="<<index<<" skips="<<skips<<" survivors="<<surv<<" grids="<<grids<<" nodes="<<nodes<<" leaves="<<leaves<<" maxLeaf="<<maxLeaf<<"\n";} }
