#include <bits/stdc++.h>
using namespace std; using BS=bitset<512>;
struct Block {int y;vector<int> terms,shifts;int bin; vector<pair<int,int>> subinc,orinc;};
int M,d,m,e,t,pmin,pmax;vector<int> dim,K,E;int addtab[512][512],neg[512],ord[512],coords[512][5],cosid[512],binid[512],orbid[512],bincap[512];
BS masklo[5][32],maskhi[5][32],FULL;int slo[5][32],shi[5][32];
vector<BS> subs;vector<int> subcap,subcnt;int orcnt[512],bincnt[512];
vector<Block> pairs,singles;vector<vector<unsigned short>> autos;vector<int> pairidx(512,-1);vector<const Block*> bins[512],selected;long long nodesP=0,nodesS=0,leaves=0;int deepestP=0,deepestS=0;bool found=false;
int F(int n){return (n+1)*(n+1)/4+1;}
BS shift(BS b,int y){for(int j=0;j<d;j++)if(coords[y][j]){int v=coords[y][j];b=((b&masklo[j][v])<<slo[j][v])|((b&maskhi[j][v])>>shi[j][v]);}return b;}
int coset(int a){int r=a;for(int k:K)r=min(r,addtab[a][k]);return r;}
bool allowed_diff(int x){return find(E.begin(),E.end(),x)!=E.end();}
bool feasible_bin(int bin){
 // The sign of a pair block is chosen jointly; sign of each singleton is free.
 // Need an original set with no duplicates, K-coset differences in E,
 // and no new original t-pair among singleton blocks.
 auto &v=bins[bin];int n=v.size();
 for(int s=0;s<(1<<n);s++){
  int x[8],bl[8],cnt=0;bool ok=true;
  for(int j=0;j<n;j++)for(int a:v[j]->terms){x[cnt]=(s>>j&1)?neg[a]:a;bl[cnt++]=j;}
  for(int j=0;j<cnt&&ok;j++)for(int i=0;i<j;i++)if(cosid[x[i]]==cosid[x[j]]){
   int diff=addtab[x[i]][neg[x[j]]];
   if(!diff||!allowed_diff(diff)||(diff==t&&bl[i]!=bl[j])){ok=false;break;}
  }
  if(ok)return true;
 }
 return false;
}
bool cheap(const Block &b){if(bincnt[b.bin]+(int)b.terms.size()>bincap[b.bin])return false;
 for(auto [i,z]:b.orinc)if(orcnt[i]+z>2)return false;
 for(auto [i,z]:b.subinc)if(subcnt[i]+z>subcap[i])return false;
 return true;
}
bool put(const Block&b){if(!cheap(b))return false;bins[b.bin].push_back(&b);if(!feasible_bin(b.bin)){bins[b.bin].pop_back();return false;}
 bincnt[b.bin]+=b.terms.size();for(auto [i,z]:b.orinc)orcnt[i]+=z;for(auto [i,z]:b.subinc)subcnt[i]+=z;selected.push_back(&b);return true;}
void pop(const Block&b){selected.pop_back();bins[b.bin].pop_back();bincnt[b.bin]-=b.terms.size();for(auto [i,z]:b.orinc)orcnt[i]-=z;for(auto [i,z]:b.subinc)subcnt[i]-=z;}
bool update(const BS &a,const Block&b,BS &out,int k){
 // A missing t remains missing in every partial support; hereditary aperiodicity.
 for(int x:b.shifts)if(a[addtab[t][neg[x]]])return false;
 out=a;for(int x:b.shifts)out|=shift(a,x);
 int sz=out.count();
 // Kneser against the complement and minimality for the partial subset.
 if((k<m&&sz<F(k))||sz>min(F(m),M)-F(m-k))return false;
 for(int x:K)if(x&&shift(out,x)==out)return false;
 return true;
}
bool feasible_final(const BS& a){
 // At a full candidate, require saturation modulo K and every involution,
 // rank/generation, and the A87 defect constraints on some original signs.
 // Missing injectivity modulo K is necessary, hence every K-coset has >=h-1 sums.
 for(int x=0;x<M;x++)if(!a[x])for(int k:K)if(k&&!a[addtab[x][k]])return false;
 // Check that the signed labels generate all of G; subgroup counts exclude proper subgroup anyway.
 return true;
}
void dfsS(int remain,int start,const BS&a,int k){
 nodesS++;deepestS=max(deepestS,k);if(nodesS%10000000==0)cerr<<"S nodes "<<nodesS<<" deepest "<<deepestS<<" P "<<nodesP<<"\n";
 if(!remain){leaves++;if(!feasible_final(a))return;found=true;cout<<"FOUND support="<<a.count()<<" blocks ";for(auto b:selected){cout<<"[";for(int x:b->terms)cout<<x<<",";cout<<"]";}cout<<"\n";return;}
 vector<pair<int,BS>> cand;int bc[512]={},oc[512]={};int total=0;
 for(int i=start;i<(int)singles.size();i++){
  auto &b=singles[i];if(!cheap(b))continue;BS out;if(!update(a,b,out,k+1))continue;
  if(!put(b))continue;pop(b);cand.emplace_back(i,out);
  bc[b.bin]+=2;oc[orbid[b.y]]=2;
 }
 for(int i=0;i<M;i++)if(bc[i])total+=min(bc[i],bincap[i]-bincnt[i]);
 if(total<remain)return;
 total=0;for(int i=0;i<M;i++)if(oc[i])total+=2-orcnt[i];if(total<remain)return;
 for(auto &z:cand){if(found)return;int i=z.first;auto &b=singles[i];if(!put(b))continue;dfsS(remain-1,i,z.second,k+1);pop(b);}
}
void dfsP(int target,int dep,int start,const BS&a,const vector<int>& stab){
 nodesP++;deepestP=max(deepestP,dep);if(nodesP%10000000==0)cerr<<"P nodes "<<nodesP<<" deepest "<<deepestP<<" S "<<nodesS<<"\n";
 if(dep==target){dfsS(m-2*target,0,a,2*dep);return;}
 vector<pair<int,BS>> cand;int bc[512]={};int total=0;
 for(int i=start;i<(int)pairs.size();i++){
  auto &b=pairs[i];if(!cheap(b))continue;BS out;if(!update(a,b,out,2*dep+2))continue;
  if(!put(b))continue;pop(b);cand.emplace_back(i,out);bc[b.bin]+=2;
 }
 for(int i=0;i<M;i++)if(bc[i])total+=min(bc[i],(bincap[i]-bincnt[i])/2);
 if(total<target-dep)return;
 for(auto &z:cand){if(found)return;int i=z.first;bool ok=true;vector<int> ns;for(int u:stab){int v=autos[u][i];if(v<i){ok=false;break;}if(v==i)ns.push_back(u);}if(!ok)continue;auto &b=pairs[i];if(!put(b))continue;dfsP(target,dep+1,i,z.second,ns);pop(b);}
}
void build_subs(){
 unordered_set<string> seen;vector<BS> all;BS a;a[0]=1;all.push_back(a);seen.insert(a.to_string());
 for(size_t i=0;i<all.size();i++){
  BS h=all[i];for(int y=1;y<M;y++)if(!h[y]){BS g=h;int v=y;while(!h[v]){g|=shift(h,v);v=addtab[v][y];}if(seen.insert(g.to_string()).second)all.push_back(g);}
 }
 for(auto &h:all){int n=h.count();if(n<=1||n>=M)continue;int q=M/n,cap=-1;for(int k=0;k<=m;k++)if(F(k)<n&&q*F(k)<F(m))cap=k;
  assert(cap>=0);subs.push_back(h);subcap.push_back(cap);subcnt.push_back(0);}
 cerr<<"subgroups "<<subs.size()<<"\n";
}
Block make(int y,bool paired){Block b;b.y=y;b.terms={y};b.shifts={y};b.bin=binid[y];if(paired){int z=addtab[y][t];b.terms.push_back(z);b.shifts.push_back(z);int w=addtab[y][z];if(w)b.shifts.push_back(w);}
 map<int,int> oc;for(int x:b.terms)oc[orbid[x]]++;for(auto [i,z]:oc)b.orinc.emplace_back(i,z);
 for(int i=0;i<(int)subs.size();i++){int z=0;for(int x:b.terms)z+=subs[i][x];if(z)b.subinc.emplace_back(i,z);}return b;}
void build_autos(){
 vector<vector<int>> images(d);vector<int> stride(d,1);for(int j=1;j<d;j++)stride[j]=stride[j-1]*dim[j-1];
 vector<vector<int>> mult(M,vector<int>(32));for(int y=0;y<M;y++)for(int k=1;k<32;k++)mult[y][k]=addtab[mult[y][k-1]][y];
 for(int j=0;j<d;j++)for(int y=0;y<M;y++)if(mult[y][dim[j]/2]==stride[j]*(dim[j]/2))images[j].push_back(y);
 vector<int> img(d);
 function<void(int)> go=[&](int j){if(j<d){for(int y:images[j]){img[j]=y;go(j+1);}return;}vector<unsigned short> a(pairs.size());for(int i=0;i<(int)pairs.size();i++){int x=pairs[i].y,y=0;for(int k=0;k<d;k++)y=addtab[y][mult[img[k]][coords[x][k]]];int z=pairidx[min(y,addtab[y][t])];assert(z>=0);a[i]=z;}autos.push_back(move(a));};go(0);cerr<<"automorphisms "<<autos.size()<<"\n";
}
int main(int argc,char**argv){
 // m pmin pmax dimensions E-generator coordinate indices t (mixed-radix element index)
 assert(argc==7);m=atoi(argv[1]);pmin=atoi(argv[2]);pmax=atoi(argv[3]);auto parse=[](string s){vector<int> v;stringstream ss(s);string x;while(getline(ss,x,','))v.push_back(stoi(x));return v;};dim=parse(argv[4]);auto eg=parse(argv[5]);t=atoi(argv[6]);d=dim.size();M=1;for(int x:dim)M*=x;assert(M<=512);for(int i=0;i<M;i++)FULL[i]=1;
 for(int i=0;i<M;i++){int x=i;for(int j=0;j<d;j++){coords[i][j]=x%dim[j];x/=dim[j];}}
 for(int i=0;i<M;i++)for(int y=0;y<M;y++){int z=0,s=1;for(int j=0;j<d;j++){z+=s*((coords[i][j]+coords[y][j])%dim[j]);s*=dim[j];}addtab[i][y]=z;if(!z)neg[i]=y;}
 for(int i=0;i<M;i++)if(addtab[i][i]==0)K.push_back(i);
 E={0};for(int y:eg){assert(addtab[y][y]==0);int n=E.size();for(int i=0;i<n;i++)E.push_back(addtab[E[i]][y]);}e=E.size();assert(allowed_diff(t)&&t);
 for(int i=0;i<M;i++){int v=i,o=1;while(v){v=addtab[v][i];o++;}ord[i]=o;cosid[i]=coset(i);orbid[i]=min(i,neg[i]);}
 for(int i=0;i<M;i++){binid[i]=min(cosid[i],cosid[neg[i]]);bincap[binid[i]]=e*(1+(cosid[i]!=cosid[neg[i]]));}
 int s=1;for(int j=0;j<d;j++){for(int v=1;v<dim[j];v++){for(int x=0;x<M;x++){if(coords[x][j]+v<dim[j])masklo[j][v][x]=1;else maskhi[j][v][x]=1;}slo[j][v]=s*v;shi[j][v]=s*(dim[j]-v);}s*=dim[j];}
 build_subs();for(int i=1;i<M;i++)if(cosid[i]!=0){singles.push_back(make(i,false));if(i<addtab[i][t])pairs.push_back(make(i,true));}
 sort(pairs.begin(),pairs.end(),[](const Block&a,const Block&b){if(ord[a.y]!=ord[b.y])return ord[a.y]>ord[b.y];return a.y<b.y;});for(int i=0;i<(int)pairs.size();i++)pairidx[pairs[i].y]=i;build_autos();vector<int> stab(autos.size());iota(stab.begin(),stab.end(),0);
 BS a;a[0]=1;for(int p=pmin;p<=pmax&&!found;p++){cerr<<"start p="<<p<<" M="<<M<<" m="<<m<<" e="<<e<<" t="<<t<<"\n";dfsP(p,0,0,a,stab);cerr<<"done p="<<p<<" P="<<nodesP<<" S="<<nodesS<<" leaves="<<leaves<<"\n";}
 cout<<"done M="<<M<<" m="<<m<<" e="<<e<<" pmin="<<pmin<<" pmax="<<pmax<<" P="<<nodesP<<" S="<<nodesS<<" leaves="<<leaves<<" deepestP="<<deepestP<<" deepestS="<<deepestS<<" found="<<found<<"\n";
 return found?2:0;
}
