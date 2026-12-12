#include <bits/stdc++.h>
using namespace std;
#ifndef MAXG
#define MAXG 2048
#endif
using BS=bitset<MAXG>;
struct Block{int y,typ,power;vector<int> terms,shifts,orig[2];int bin;vector<pair<int,int>> subinc,orinc;};
int M,d,m,e,t,pmin,pmax,D0,tshift,trank,slack,flag2,flag4; bool bad2[MAXG],bad4[MAXG];int parity[MAXG],gain[MAXG];vector<int> dim,K,E;int addtab[MAXG][MAXG],neg[MAXG],ord[MAXG],coords[MAXG][5],cosid[MAXG],binid[MAXG],orbid[MAXG],bincap[MAXG];
BS masklo[5][64],maskhi[5][64],zetaHi[11];vector<BS> degmask;int slo[5][64],shi[5][64];
vector<BS> subs;vector<int> subcap,subcnt;int orcnt[MAXG],bincnt[MAXG],reserved[MAXG];vector<Block> blocks[4];vector<vector<unsigned short>> autos;vector<int> offset(4),idx[4];vector<const Block*> bins[MAXG],selected;
long long nodes[4]={},leaves=0;int deepest[4]={};bool found=false;int F(int n){return (n+1)*(n+1)/4+1;}
BS shift(BS b,int y){for(int j=0;j<d;j++)if(coords[y][j]){int v=coords[y][j];b=((b&masklo[j][v])<<slo[j][v])|((b&maskhi[j][v])>>shi[j][v]);}return b;}
int coset(int a){int r=a;for(int k:K)r=min(r,addtab[a][k]);return r;}
bool allowed_diff(int x){return find(E.begin(),E.end(),x)!=E.end();}
bool feasible_bin(int bin){auto&v=bins[bin];int n=v.size();for(int s=0;s<(1<<n);s++){int x[8],bl[8],cnt=0;bool ok=true;for(int j=0;j<n;j++)for(int a:v[j]->orig[s>>j&1]){x[cnt]=a;bl[cnt++]=j;}for(int j=0;j<cnt&&ok;j++)for(int i=0;i<j;i++)if(cosid[x[i]]==cosid[x[j]]){int diff=addtab[x[i]][neg[x[j]]];if(!diff||!allowed_diff(diff)||(diff==t&&bl[i]!=bl[j])){ok=false;break;}}if(ok)return true;}return false;}
bool cheap(const Block&b){if(b.typ<=1)for(auto a:selected)if(a->typ<=1){int u=addtab[a->y][b.y],v=addtab[a->y][neg[b.y]];if((flag2&&(bad2[u]||bad2[v]))||(flag4&&b.typ==0&&a->typ==0&&(bad4[u]||bad4[v])))return false;}if(bincnt[b.bin]+(int)b.terms.size()>bincap[b.bin])return false;for(auto [i,z]:b.orinc)if(reserved[i]||orcnt[i]+z>2||(b.typ<3&&orcnt[i]))return false;for(auto [i,z]:b.subinc)if(subcnt[i]+z>subcap[i])return false;return true;}
bool put(const Block&b){if(!cheap(b))return false;bins[b.bin].push_back(&b);if(!feasible_bin(b.bin)){bins[b.bin].pop_back();return false;}bincnt[b.bin]+=b.terms.size();for(auto [i,z]:b.orinc){orcnt[i]+=z;if(b.typ<3)reserved[i]++;}for(auto [i,z]:b.subinc)subcnt[i]+=z;selected.push_back(&b);return true;}
void pop(const Block&b){selected.pop_back();bins[b.bin].pop_back();bincnt[b.bin]-=b.terms.size();for(auto [i,z]:b.orinc){orcnt[i]-=z;if(b.typ<3)reserved[i]--;}for(auto [i,z]:b.subinc)subcnt[i]-=z;}
bool update(const BS&a,const Block&b,BS&out,int k){for(int x:b.shifts)if(a[addtab[t][neg[x]]])return false;out=a;for(int x:b.shifts)out|=shift(a,x);int sz=out.count();if((k<m&&sz<F(k))||sz>min(F(m),M)-F(m-k))return false;for(int x:K)if(x&&shift(out,x)==out)return false;return true;}
BS polyupdate(BS a,const Block&b){for(int i=0;i<b.power;i++)a^=shift(a,b.y);return a;}
bool lowdeg(BS a,int bound){if(bound<0)return false;for(int j=0;(1<<j)<M;j++)a^=(a&zetaHi[j])>>(1<<j);return (a&degmask[min(bound,D0)]).any();}
bool feasible_final(const BS&a){for(int x=0;x<M;x++)if(!a[x])for(int k:K)if(k&&!a[addtab[x][k]])return false;return true;}
// counts: quadruples, triples, self-pairs, remaining singleton labels.
uint64_t addspan(uint64_t a,int v){uint64_t b=a;while(a){int j=__builtin_ctzll(a);a&=a-1;b|=1ULL<<(j^v);}return b;}
int rankspan(uint64_t a){return __builtin_ctz(__builtin_popcountll(a));}
void dfs(array<int,4> rem,int typ,int start,const BS&a,int k,const vector<int>&stab,const BS&poly,int powdone,uint64_t span,int sgain){
 if(found)return;
 while(typ<4&&!rem[typ]){typ++;start=0;}
 if(typ==4){leaves++;if(!feasible_final(a))return;found=true;cout<<"FOUND support="<<a.count()<<" blocks ";for(auto b:selected){cout<<"[";for(int x:b->terms)cout<<x<<",";cout<<"]";}cout<<"\n";return;}
 nodes[typ]++;deepest[typ]=max(deepest[typ],k);if(nodes[typ]%10000000==0)cerr<<"typ "<<typ<<" nodes "<<nodes[typ]<<" deepest "<<deepest[typ]<<"\n";
 int size=4-typ,need=rem[typ];if(typ==2)size=2;if(typ==3)size=1;
 int degree=3*rem[0]+2*rem[1]+rem[2]-(typ==0?3:typ==1?2:typ==2?1:0);
 vector<pair<int,BS>> cand;int bc[MAXG]={},oc[MAXG]={};int total=0;
 for(int i=start;i<(int)blocks[typ].size();i++){
  auto&b=blocks[typ][i];if(!cheap(b))continue;BS out;if(!update(a,b,out,k+size))continue;
  uint64_t sp=(typ==1||typ==3)?addspan(span,parity[b.y]):span;int sg=typ==3?max(sgain,gain[b.y]):sgain;BS np=typ<3?polyupdate(poly,b):poly;
  if(np.none()||!lowdeg(np,min(D0-degree,tshift+powdone+b.power+slack-rankspan(sp)-sg)))continue;
  if(!put(b))continue;pop(b);cand.emplace_back(i,out);bc[b.bin]+=typ<3?1:2;for(auto [j,z]:b.orinc)oc[j]=2;
 }
 for(int i=0;i<M;i++)if(bc[i])total+=min(bc[i],(bincap[i]-bincnt[i])/size);if(total<need)return;
 if(typ==3){total=0;for(int i=0;i<M;i++)if(oc[i])total+=2-orcnt[i];if(total<need)return;}
 // Every remaining grouped block is distinct. Greedy coloring of the compatibility graph.
 if(typ<3&&need>=3&&cand.size()<=96){
  vector<vector<int>> colors;
  for(int j=0;j<(int)cand.size();j++){
   auto &b=blocks[typ][cand[j].first];bool assigned=false;
   for(auto &color:colors){bool independent=true;
    for(int i:color){auto &c=blocks[typ][cand[i].first];bool compatible=true;
     if(b.bin==c.bin&&bincnt[b.bin]+2*size>bincap[b.bin])compatible=false;
     for(auto [u,n]:b.orinc)for(auto [v,z]:c.orinc)if(u==v)compatible=false;
     if(compatible)for(int x:b.shifts)if(cand[i].second[addtab[t][neg[x]]]){compatible=false;break;}
     if(compatible){independent=false;break;}
    }
    if(independent){color.push_back(j);assigned=true;break;}
   }
   if(!assigned)colors.push_back({j});if((int)colors.size()>=need)break;
  }
  if((int)colors.size()<need)return;
 }
 rem[typ]--;
 for(auto&z:cand){if(found)return;int i=z.first;vector<int> ns;bool ok=true;if(typ<3){int a=offset[typ]+i;for(int u:stab){int v=autos[u][a];if(v<a){ok=false;break;}if(v==a)ns.push_back(u);}}if(!ok)continue;auto&b=blocks[typ][i];if(!put(b))continue;dfs(rem,typ,i+(typ<3),z.second,k+size,ns,typ<3?polyupdate(poly,b):poly,powdone+b.power,(typ==1||typ==3)?addspan(span,parity[b.y]):span,typ==3?max(sgain,gain[b.y]):sgain);pop(b);}
}
void build_subs(){unordered_set<string> seen;vector<BS> all;BS a;a[0]=1;all.push_back(a);seen.insert(a.to_string());for(size_t i=0;i<all.size();i++){BS h=all[i];for(int y=1;y<M;y++)if(!h[y]){BS g=h;int v=y;while(!h[v]){g|=shift(h,v);v=addtab[v][y];}if(seen.insert(g.to_string()).second)all.push_back(g);}}for(auto&h:all){int n=h.count();if(n<=1||n>=M)continue;int q=M/n,cap=-1;for(int k=0;k<=m;k++)if(F(k)<n&&q*F(k)<F(m))cap=k;assert(cap>=0);subs.push_back(h);subcap.push_back(cap);subcnt.push_back(0);}cerr<<"subgroups "<<subs.size()<<"\n";}
Block make(int y,int typ){Block b;b.y=y;b.typ=typ;b.power=typ==0?3:typ==1?2:typ==2?1:0;b.bin=binid[y];int z=addtab[y][t];if(typ==0){b.terms={y,z,y,z};b.orig[0]={y,z,neg[y],neg[z]};b.orig[1]=b.orig[0];}else if(typ==1){b.terms={y,z,y};b.orig[0]={y,z,neg[y]};}else if(typ==2){b.terms={y,z};b.orig[0]=b.terms;}else{b.terms={y};b.orig[0]=b.terms;}if(typ!=0)for(int a:b.orig[0])b.orig[1].push_back(neg[a]);set<int> sh{0};for(int a:b.terms){auto old=sh;for(int x:old)sh.insert(addtab[x][a]);}sh.erase(0);b.shifts.assign(sh.begin(),sh.end());map<int,int> oc;for(int x:b.terms)oc[orbid[x]]++;for(auto [i,z]:oc)b.orinc.emplace_back(i,z);for(int i=0;i<(int)subs.size();i++){int z=0;for(int x:b.terms)z+=subs[i][x];if(z)b.subinc.emplace_back(i,z);}return b;}
void build_autos(){vector<vector<int>> images(d);vector<int> stride(d,1);for(int j=1;j<d;j++)stride[j]=stride[j-1]*dim[j-1];vector<vector<int>> mult(M,vector<int>(64));for(int y=0;y<M;y++)for(int k=1;k<64;k++)mult[y][k]=addtab[mult[y][k-1]][y];for(int j=0;j<d;j++)for(int y=0;y<M;y++)if(mult[y][dim[j]/2]==stride[j]*(dim[j]/2))images[j].push_back(y);vector<int> img(d);int N=offset[3],lim=max(1000,min(50000,20000000/max(1,N)));function<void(int)> go=[&](int j){if(autos.size()>=(size_t)lim)return;if(j<d){for(int y:images[j]){img[j]=y;go(j+1);if(autos.size()>=(size_t)lim)break;}return;}vector<unsigned short>a(N);for(int typ=0;typ<3;typ++)for(int i=0;i<(int)blocks[typ].size();i++){int x=blocks[typ][i].y,y=0;for(int k=0;k<d;k++)y=addtab[y][mult[img[k]][coords[x][k]]];if(typ!=1)y=min(y,addtab[y][t]);int z=idx[typ][y];assert(z>=0);a[offset[typ]+i]=offset[typ]+z;}autos.push_back(move(a));};go(0);cerr<<"automorphisms "<<autos.size()<<" (subset of socle-fixed group)\n";}
int main(int argc,char**argv){assert(argc==9||argc==10);flag2=atoi(argv[7]);flag4=atoi(argv[8]);m=atoi(argv[1]);pmin=atoi(argv[2]);pmax=atoi(argv[3]);auto parse=[](string s){vector<int>v;stringstream ss(s);string x;while(getline(ss,x,','))v.push_back(stoi(x));return v;};dim=parse(argv[4]);auto eg=parse(argv[5]);t=atoi(argv[6]);d=dim.size();M=1;for(int x:dim)M*=x;assert(M<=MAXG);for(int i=0;i<M;i++){int x=i;for(int j=0;j<d;j++){coords[i][j]=x%dim[j];x/=dim[j];}}for(int i=0;i<M;i++)for(int y=0;y<M;y++){int z=0,s=1;for(int j=0;j<d;j++){z+=s*((coords[i][j]+coords[y][j])%dim[j]);s*=dim[j];}addtab[i][y]=z;if(!z)neg[i]=y;}for(int i=0;i<M;i++)if(addtab[i][i]==0)K.push_back(i);E={0};for(int y:eg){assert(addtab[y][y]==0);int n=E.size();for(int i=0;i<n;i++)E.push_back(addtab[E[i]][y]);}e=E.size();assert(allowed_diff(t)&&t);for(int i=0;i<M;i++){int v=i,o=1;while(v){v=addtab[v][i];o++;}ord[i]=o;cosid[i]=coset(i);orbid[i]=min(i,neg[i]);}for(int i=0;i<M;i++){int v=addtab[i][i];bad2[i]=(ord[i]==4&&!allowed_diff(v));bad4[i]=(ord[i]==8&&!allowed_diff(addtab[v][v]));}for(int i=0;i<M;i++){binid[i]=min(cosid[i],cosid[neg[i]]);bincap[binid[i]]=e*(1+(cosid[i]!=cosid[neg[i]]));}int s=1;for(int j=0;j<d;j++){for(int v=1;v<dim[j];v++){for(int x=0;x<M;x++){if(coords[x][j]+v<dim[j])masklo[j][v][x]=1;else maskhi[j][v][x]=1;}slo[j][v]=s*v;shi[j][v]=s*(dim[j]-v);}s*=dim[j];}
 build_subs();for(int i=1;i<M;i++)if(cosid[i]!=0){blocks[3].push_back(make(i,3));int z=addtab[i][t];if(z==neg[i]){if(i<z)blocks[2].push_back(make(i,2));}else{if(i<z)blocks[0].push_back(make(i,0));blocks[1].push_back(make(i,1));}}for(int j=0;j<3;j++){sort(blocks[j].begin(),blocks[j].end(),[](const Block&a,const Block&b){if(ord[a.y]!=ord[b.y])return ord[a.y]>ord[b.y];return a.y<b.y;});idx[j].assign(M,-1);for(int i=0;i<(int)blocks[j].size();i++)idx[j][blocks[j][i].y]=i;offset[j+1]=offset[j]+blocks[j].size();}build_autos();vector<int>stab(autos.size());iota(stab.begin(),stab.end(),0);D0=0;for(int n:dim)D0+=n-1;int tc=-1;for(int j=0;j<d;j++)if(coords[t][j]){assert(tc<0&&coords[t][j]==dim[j]/2);tc=j;}assert(tc>=0);tshift=dim[tc]/2;trank=d-(tshift==1);for(int y=1;y<M;y++){int h=64;for(int j=0;j<d;j++){int n=dim[j]/(j==tc?2:1),v=coords[y][j]%n;if(v){h=min(h,1<<__builtin_ctz(v));if(v&1)parity[y]|=1<<j;}}gain[y]=h-1;}degmask.resize(D0+1);for(int i=0;i<M;i++){int v=0;for(int j=0;j<d;j++)v+=coords[i][j];for(int j=v;j<=D0;j++)degmask[j][i]=1;for(int j=0;(1<<j)<M;j++)if(i&(1<<j))zetaHi[j][i]=1;}BS a;a[0]=1;BS poly=a;poly[t]=1;
 for(int p=pmin;p<=pmax&&!found;p++){slack=D0-tshift+trank-2*p;if(slack<0||(slack==0&&m>2*p)){cerr<<"derivative excludes p="<<p<<"\n";continue;}for(int u=0;u<=e/2&&u<=p&&!found;u++)if(argc==9||u==atoi(argv[9]))for(int q=0;2*q+u<=p&&!found;q++){int c=p-2*q-u,v=m-2*p-c;if(v<0)continue;array<int,4>rem={q,c,u,v};cerr<<"start p="<<p<<" q="<<q<<" c="<<c<<" u="<<u<<" singles="<<v<<"\n";if(u==1){rem[2]=0;for(int i=0;i<(int)blocks[2].size();i++){auto &b=blocks[2][i];vector<int> ns;bool ok=true;int j=offset[2]+i;for(int g:stab){int v=autos[g][j];if(v<j){ok=false;break;}if(v==j)ns.push_back(g);}if(!ok)continue;BS out;if(!update(a,b,out,2)||!put(b))continue;BS np=polyupdate(poly,b);if(lowdeg(np,tshift+1+slack))dfs(rem,0,0,out,2,ns,np,1,1,0);pop(b);}}else dfs(rem,0,0,a,0,stab,poly,0,1,0);cerr<<"done nodes "<<nodes[0]<<","<<nodes[1]<<","<<nodes[2]<<","<<nodes[3]<<"\n";}}
 cout<<"done M="<<M<<" m="<<m<<" e="<<e<<" pmin="<<pmin<<" pmax="<<pmax<<" nodes="<<nodes[0]<<","<<nodes[1]<<","<<nodes[2]<<","<<nodes[3]<<" leaves="<<leaves<<" found="<<found<<"\n";return found?2:0;
}
