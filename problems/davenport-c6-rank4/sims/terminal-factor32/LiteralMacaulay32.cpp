// Literal polynomial certificates for every count profile, without the span filter.
#define MACAULAY32_LIBRARY
#include "Macaulay32.cpp"
using CK=uint64_t;using CP=map<CK,int>; // 3-bit exponents in 0..4, up to 21 variables
CK ckVar(int v){assert(v<21);return CK(1)<<(3*v);}
CK ckMul(CK a,CK b){CK c=0;for(int j=0;a||b;j++,a>>=3,b>>=3){int r=(a&7)+(b&7);if(r)c|=CK(1+(r-1)%4)<<(3*j);}return c;}
CK ckFromKey(Key k){CK m=0;for(;k;k>>=BITS)m=ckMul(m,ckVar((k&MASK)-1));return m;}
CP ckFromSP(const SP&p){CP q;for(auto[k,v]:p)put(q,ckFromKey(k),v);return q;}
CP ckPolyMul(const CP&a,const CP&b){CP c;for(auto[k,u]:a)for(auto[l,v]:b)put(c,ckMul(k,l),u*v);return c;}
struct Node{int src=-1,v=-1,child=-1;vector<pair<int,int>> sum;};
struct TraceMac:Mac{
 vector<Node> nodes;vector<int> bnode;int last=-1;vector<int> masks;
 TraceMac(const vector<int>&v,int d):Mac(v,d),bnode(keys.size(),-1){}
 int node(Node x){nodes.push_back(move(x));return nodes.size()-1;}
 void insert(vector<uint8_t>a,int h){int n=keys.size();vector<pair<int,int>> dep{{h,1}};for(int i=0;i<n;i++)if(a[i]){if(i==n-1){int c=inv[a[i]];for(auto&[j,k]:dep)k=md(k*c);last=node({-1,-1,-1,move(dep)});bad=true;return;}if(basis[i].empty()){int c=inv[a[i]];for(int j=i;j<n;j++)a[j]=a[j]*c%5;for(auto&[j,k]:dep)k=md(k*c);bnode[i]=node({-1,-1,-1,move(dep)});basis[i]=move(a);todo.push_back(i);rank++;return;}int c=5-a[i];dep.push_back({bnode[i],c});auto&b=basis[i];for(int j=i;j<n;j++)a[j]=(a[j]+c*b[j])%5;}}
 bool closeTrace(const vector<SP>&eq){for(int i=0;i<(int)eq.size();i++){const auto p=fieldred(eq[i]);vector<uint8_t>a(keys.size());for(auto[k,v]:p)a[index.at(k)]=v;insert(move(a),node({i,-1,-1,{}}));if(bad)return true;}while(!todo.empty()){int i=todo.front();todo.pop_front();const auto&a=basis[i];int w=wt(keys[i]);for(int v:vars)if(w+varwt[v]<=D){vector<uint8_t>r(keys.size());for(int j=i;j<(int)keys.size();j++)if(a[j]){Key k=fieldred(keymul(keys[j],var(v)));int h=index.at(k);r[h]=(r[h]+a[j])%5;}muls++;insert(move(r),node({-1,v,bnode[i],{}}));if(bad)return true;}}return bad;}
 vector<CP> certificate(const vector<SP>&eq){assert(bad&&last>=0);vector<CP> p(nodes.size()),result(eq.size());p[last][0]=1;for(int i=last;i>=0;i--){if(p[i].empty())continue;const Node&n=nodes[i];if(n.src>=0)addsp(result[n.src],p[i]);else if(n.v>=0){CK v=ckVar(n.v);for(auto[k,c]:p[i])put(p[n.child],ckMul(k,v),c);}else for(auto[j,c]:n.sum)addsp(p[j],p[i],c);CP().swap(p[i]);}CP s;for(int i=0;i<(int)eq.size();i++)addsp(s,ckPolyMul(result[i],ckFromSP(eq[i])));assert((s==CP{{0,1}}));return result;}
};
vector<pair<int,Row>> literalRows32(const array<int,12>&y){vector<pair<int,Row>> rows;EqBasis B;int rank=0;for(int mask:kernel){V v{};for(int g=0;g<12;g++)v=plusv(v,ex[y[g]],3*(1-2*(mask>>g&1)));Row r{};for(int i=0;i<20;i++){int b=624-mons[13][i],z=1;for(int j=0;j<4;j++)for(int k=1;k<=ex[b][j];k++)z=md(z*v[j]*inv[k]);r[i]=z;}for(int j=0;j<4;j++)r[20+j]=v[j];r[24]=mask==0?1:mask==4095?4:0;B.insert(r);int nr=B.rows().size();if(nr>rank){rows.push_back({mask,r});rank=nr;}}return rows;}
struct LiteralSearch:Search{
 array<int,12> ys{};vector<pair<int,Row>> literals;U count=0,unresolved=0,termsOut=0,maxTerms=0,d4=0,d5=0,d6=0,d7=0;int maxDegree=7;ostream* out;
 void test(){
  count++;act.clear();for(int j=0;j<(int)g.size();j++)if(counts[j])act.push_back(j);int n=act.size();assert(n<=6);for(int k=1;k<=4;k++){terms[k].clear();W[k].assign(n,Poly{});basis[k]=Basis{};}vector<int>r(n);build(0,0,0,{1},r);
  vector<array<SP,5>> E(n);varwt.clear();vector<int> vars;auto alloc=[&](int w){int j=varwt.size();varwt.push_back(w);vars.push_back(j);return SP{{var(j),1}};};int pivot=-1;int total=S[3];
  for(int j=0;j<n;j++){E[j][0]={{0,1}};const auto&gg=g[act[j]];if(gg.lifts.size()==1){int c=1;for(int k=1;k<=min(4,counts[act[j]]);k++){c=md(c*(counts[act[j]]-k+1)*inv[k]*gg.lifts[0]);if(c)E[j][k]={{0,c}};}total=md(total-md(counts[act[j]]*gg.lifts[0]));}else if(pivot<0)pivot=j;}
  for(int j=0;j<n;j++)if(g[act[j]].lifts.size()>1&&j!=pivot)E[j][1]=alloc(1);
  if(pivot>=0){if(total)E[pivot][1]={{0,total}};for(int j=0;j<n;j++)if(g[act[j]].lifts.size()>1&&j!=pivot)addsp(E[pivot][1],E[j][1],4);}
  for(int k=2;k<=4;k++)for(int j=0;j<n;j++)if(counts[act[j]]>=k&&g[act[j]].lifts.size()>1)E[j][k]=alloc(k);
  assert(varwt.size()<=21);
  array<SP,20>P;auto addTerm=[&](const Poly&w,const SP&q){for(int i=0;i<20;i++)if(w[i])addsp(P[i],q,w[i]);};for(int k=1;k<=4;k++){for(int j=0;j<n;j++)if(nz(W[k][j]))addTerm(W[k][j],E[j][k]);for(const Term&t:terms[k]){SP q{{0,1}};for(int j=0;j<n;j++)if(t.r[j])q=mulsp(q,E[j][t.r[j]]);if(!q.empty())addTerm(t.w,q);}}
  array<SP,625> cov;for(int h=0;h<n;h++){int j=act[h];for(int a=0;a<3;a++)for(int b=0;b<3;b++)put(cov[p5[a]+p5[b]],0,md(counts[j]*g[j].u[a]*g[j].u[b]));for(int a=0;a<3;a++)addsp(cov[125+p5[a]],E[h][1],md(2*g[j].u[a]));addsp(cov[250],mulsp(E[h][1],E[h][1]));addsp(cov[250],E[h][2],3);}
  array<SP,4> Q1;for(int i=0;i<20;i++)for(int j=0;j<4;j++)if(covidx[i][j]>=0)addsp(Q1[j],mulsp(P[i],cov[covidx[i][j]]),4);
  vector<SP> eqs;vector<int> maskids;if(pivot<0&&total){eqs.push_back(SP{{0,md(-total)}});maskids.push_back(4096);}else for(const auto&[mask,row]:literals){SP p;if(row[24])put(p,0,md(-row[24]));for(int i=0;i<20;i++)if(row[i])addsp(p,P[i],row[i]);for(int j=0;j<4;j++)if(row[20+j])addsp(p,Q1[j],row[20+j]);if(!p.empty()){assert(maxwt(p)<=4);eqs.push_back(move(p));maskids.push_back(mask);}}
  for(int d=4;d<=maxDegree;d++){TraceMac m(vars,d);if(!m.closeTrace(eqs))continue;auto cert=m.certificate(eqs);if(d==4)d4++;else if(d==5)d5++;else if(d==6)d6++;else d7++;
   U t=0;for(auto&p:cert)t+=p.size();termsOut+=t;maxTerms=max(maxTerms,t);
   ostream&o=*out;o<<"{\"id\":"<<id<<",\"counts\":[";for(int j=0;j<(int)counts.size();j++){if(j)o<<",";o<<counts[j];}o<<"],\"vars\":"<<vars.size()<<",\"degree\":"<<d;
   if(getenv("SNIPER_MAC_TRACE")){
    vector<int> used(m.nodes.size());used[m.last]=1;for(int i=m.last;i>=0;i--)if(used[i]){auto&nd=m.nodes[i];if(nd.v>=0)used[nd.child]=1;else for(auto[j,c]:nd.sum)if(c)used[j]=1;}
    vector<int> remap(m.nodes.size(),-1);int idx=0;for(int i=0;i<(int)used.size();i++)if(used[i])remap[i]=idx++;
    o<<",\"trace\":[";bool first=true;for(int i=0;i<(int)used.size();i++)if(used[i]){if(!first)o<<",";first=false;auto&nd=m.nodes[i];if(nd.src>=0)o<<"[0,"<<maskids[nd.src]<<"]";else if(nd.v>=0)o<<"[1,"<<nd.v<<","<<remap[nd.child]<<"]";else{o<<"[2,[";bool f=true;for(auto[j,c]:nd.sum)if(c){assert(remap[j]>=0);if(!f)o<<",";f=false;o<<"["<<remap[j]<<","<<c<<"]";}o<<"]]";}}o<<"]}"<<endl;
   }else{o<<",\"certificate\":[";bool first=true;for(int i=0;i<(int)eqs.size();i++)if(!cert[i].empty()){if(!first)o<<",";first=false;o<<"["<<maskids[i]<<",[";bool q=true;for(auto[k,c]:cert[i]){if(!q)o<<",";q=false;o<<"["<<k<<","<<c<<"]";}o<<"]]";}o<<"]}"<<endl;}return;
  }unresolved++;cerr<<"UNRESOLVED "<<id<<" counts";for(int c:counts)cerr<<" "<<c;cerr<<" vars "<<vars.size()<<"\n";
 }
 void rec(int j,int n,int s,int headroom){if(headroom<0||!reach[j][n][s])return;if(j==(int)g.size()){assert(n==0&&s==0);test();return;}for(int k=0;k<=min(n,g[j].cap);k++)if(g[j].possible[k]){counts[j]=k;int w=enc(plusv(dec(s),g[j].u,-k));rec(j+1,n-k,w,headroom-max(0,k-4));}}
 void run(){int k=g.size();counts.resize(k);reach.resize(k+1);reach[k][0][0]=1;for(int j=k-1;j>=0;j--)for(int n=0;n<=13;n++)for(int s=0;s<125;s++)if(reach[j+1][n][s])for(int c=0;c<=min(13-n,g[j].cap);c++)if(g[j].possible[c])reach[j][n+c][enc(plusv(dec(s),g[j].u,c))]=1;rec(0,13,enc(S)%125,4);}
};
int main(int argc,char**argv){setup();assert(argc==5);ifstream f(argv[1]),d(argv[2]),ids(argv[3]);ofstream cert(argv[4]);assert(f&&d&&ids&&cert);set<int> selected;for(int i;ids>>i;)selected.insert(i);string a,b;int id=0,used=0;U total=0,bad=0,terms=0,mt=0;while(getline(f,a)){assert(getline(d,b));int i=id++;if(!selected.count(i))continue;istringstream x(a),z(b);string h;x>>h;assert(h=="Y");array<int,12> y;for(int&v:y)x>>v;int j,S,n;z>>j>>S>>n;assert(j==i);for(int k=0,w;k<n;k++)z>>w;z>>n;vector<int>D;for(int k=0,v,m;k<n;k++){z>>v>>m;assert(v>0&&v<625&&m>0);D.push_back(v);}assert(z);int dir=1,best=126;for(int l=1;l<625;l++)if(norm(l)==l){set<int> u;for(int v:D)u.insert(project(v,l)%125);if((int)u.size()<best){best=u.size();dir=l;}}assert(best<=6);LiteralSearch c;c.id=i;c.S=dec(project(S,dir));for(int&v:y)v=project(v,dir);c.ys=y;c.literals=literalRows32(y);c.out=&cert;map<int,set<int>> G;for(int v:D){int w=project(v,dir);G[w%125].insert(w/125);}for(auto&[u,l]:G){Group g;g.u=dec(u);g.lifts.assign(l.begin(),l.end());g.cap=(u==0||l.size()==1)?4:8;assert(g.cap<=4*(int)l.size());for(int n=0;n<=g.cap;n++)g.possible[n]=true;c.g.push_back(move(g));}
 cert<<"{\"case\":"<<i<<",\"direction\":"<<dir<<",\"y\":[";for(int j=0;j<12;j++){if(j)cert<<",";cert<<y[j];}cert<<"],\"groups\":[";for(int j=0;j<(int)c.g.size();j++){if(j)cert<<",";auto&gg=c.g[j];cert<<"["<<enc(gg.u)<<","<<gg.cap<<","<<(gg.lifts.size()==1?gg.lifts[0]:5)<<"]";}cert<<"]}"<<endl;
 c.run();used++;total+=c.count;bad+=c.unresolved;terms+=c.termsOut;mt=max(mt,c.maxTerms);cout<<i<<" "<<c.count<<" "<<c.d4<<" "<<c.d5<<" "<<c.d6<<" "<<c.d7<<" "<<c.unresolved<<" "<<c.termsOut<<" "<<c.maxTerms<<endl;
 }assert(!getline(d,b)&&id==522&&used==(int)selected.size());cerr<<"CASES "<<used<<" PROFILES "<<total<<" UNRESOLVED "<<bad<<" MULTIPLIER TERMS "<<terms<<" MAX "<<mt<<"\n";return bad?1:0;}
