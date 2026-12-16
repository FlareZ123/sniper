// Exact accelerated search. The base source provides all geometric tests.
#define MULTISECANT_LIBRARY
#include "multisecant_csp122.cpp"
#undef MULTISECANT_LIBRARY

int code5(M5 v) { int k=0; for(int a:v) k=17*k+a; return k; }
M5 center1(M5 v) { assert(v[0]==1); return affine(v,1,m(-v[1])); }
M5 two_mom(int a,int b) { M5 v{}; for(int j=0;j<=4;j++) v[j]=m(pw[a][j]+pw[b][j]); return v; }
M5 submom(M5 a,M5 b) { for(int j=0;j<=4;j++) a[j]=m(a[j]-b[j]); return a; }
M5 sumom(M5 a,M5 b) { for(int j=0;j<=4;j++) a[j]=m(a[j]+b[j]); return a; }
// Canonical orbit of mass-zero or unit moment sequence under affine height maps.
M5 orbit(M5 v) {
 if(v[0]==1)v=center1(v);
 else {assert(v[0]==0);int k=1;while(k<5&&!v[k])++k;if(k<4)v=affine(v,1,m(-v[k+1]*iv[m((k+1)*v[k])]));}
 M5 best=v;for(int l=2;l<17;l++)best=min(best,affine(v,l,0));return best;
}
struct Value { int f,l,d; }; // normalized graph, physical scale, shear value at a crossing

int rootbegin=0,rootend=1000000000;
struct FastCSP : CSP {
 using Index=unordered_map<int,vector<int>>;
 Index ix[14][14]; bool indexed[14][14]{};
 vector<char> live[14];
 uint64_t pairs=0,probes=0,states=0,removed=0,subsetchecks=0,subsetfails=0;
 struct Subset { vector<int> I; int h,pivot; vector<vector<int>> w; };
 vector<Subset> subs[14];
 struct TriCross{int i,j,w;};
 struct Tri { array<int,3>I; array<vector<int>,3>w;vector<TriCross>cross;};
 vector<Tri> tris[14];
 uint64_t trichecks=0,trifails=0;
 int pow5[17]{};
 vector<int> keys[14][14];
 map<int,vector<int>> ordinary;
 FastCSP(array<P,14> u,uint64_t limit):CSP(u,limit) {
   for(int i:ids) live[i].assign(cat[i]->size(),1);
   if(empty)return;
   for(int a=0;a<17;a++)pow5[a]=pp(a,5);
   map<P,vector<int>> M;
   for(int i=0;i<14;i++)for(int j=i+1;j<14;j++){
     P y=norm(cross(U[i],U[j]));if(M.count(y))continue;
     for(int k=0;k<14;k++)if(!dot(U[k],y))M[y].push_back(k);
   }
   for(int i:ids)for(int j:ids)if(j>i)for(int k:ids)if(k>j&&dot(U[k],cross(U[i],U[j]))){
     Tri v;v.I={i,j,k};
     auto weight=[&](P y){int w=1;for(int a=0;a<14;a++)if(a!=i&&a!=j&&a!=k)w=m(w*dot(U[a],y));return w;};
     for(int a=0;a<3;a++)for(auto p:base[v.I[a]]){int w=weight(p);assert(w);v.w[a].push_back(w);}
     for(int a=0;a<3;a++)for(int b=a+1;b<3;b++){
       int l=v.I[a],r=v.I[b];auto y=norm(cross(U[l],U[r]));int w=weight(y);
       if(w){assert(M.at(y).size()==2);v.cross.push_back({l,r,w});}
     }
     for(int a:v.I)tris[a].push_back(v);
   }
   for(auto &[y,J]:M)if(J.size()>=4){
     vector<int> avail;for(int i:J)if(cat[i])avail.push_back(i);
     for(int mask=0;mask<(1<<(int)avail.size());mask++){
       int s=__builtin_popcount((unsigned)mask);if(s<3||s>=(int)J.size())continue;
       Subset v;v.h=s;v.pivot=0;while(!y[v.pivot])v.pivot++;
       for(int a=0;a<(int)avail.size();a++)if(mask>>a&1)v.I.push_back(avail[a]);
       for(int i:v.I){vector<int>w;for(auto p:base[i]){int z=1;for(int k=0;k<14;k++)if(find(v.I.begin(),v.I.end(),k)==v.I.end())z=m(z*dot(U[k],p));assert(z);w.push_back(z);}v.w.push_back(move(w));}
       for(int i:v.I)subs[i].push_back(v);
     }
   }
 }
 bool arc() {
   for(int i:ids)for(int j:ids)if(i!=j){
     auto &k=keys[i][j]; for(auto u:C[i][j].mom)k.push_back(code5(orbit(u)));
   }
   bool changed=true;while(changed){changed=false;
     for(int i:ids)for(int j:ids)if(i!=j){
       unordered_set<int> available;for(int f=0;f<(int)live[j].size();f++)if(live[j][f])available.insert(keys[j][i][f]);
       unordered_map<int,bool> ok;
       for(int f=0;f<(int)live[i].size();f++)if(live[i][f]){
         int k=keys[i][j][f];auto it=ok.find(k);bool yes=false;
         if(it!=ok.end())yes=it->second;else {
           if(C[i][j].multi)yes=available.count(k);
           else {
             auto o=ordinary.find(k);if(o==ordinary.end()){
               M5 A=orbit(C[i][j].mom[f]);vector<int>b;
               for(int x=0;x<17;x++)for(int y=x+1;y<17;y++)b.push_back(code5(orbit(submom(two_mom(x,y),A))));
               sort(b.begin(),b.end());b.erase(unique(b.begin(),b.end()),b.end());o=ordinary.emplace(k,move(b)).first;
             }
             for(int z:o->second)if(available.count(z)){yes=true;break;}
           }
           ok[k]=yes;
         }
         if(!yes){live[i][f]=0;removed++;changed=true;}
       }
       if(find(live[i].begin(),live[i].end(),1)==live[i].end())return false;
     }
   }return true;
 }
 M5 physical(int i,int j,const State&b) {
   return affine(C[i][j].mom[b.f],b.l,val(b,C[i][j].coord));
 }
 bool check(int i,const State&b,int j) {
   auto x=physical(i,j,b),y=physical(j,i,a[j]);
   ++pairs;
   return C[i][j].multi?x==y:actual2(sumom(x,y));
 }
 Index& index(int i,int j) {
   auto &z=ix[i][j];
   if(!indexed[i][j]) {
     indexed[i][j]=true;
     for(int f=0;f<(int)cat[i]->size();f++) if(live[i][f]) {
       auto u=C[i][j].mom[f];
       if(!C[i][j].multi)u=center1(u);
       z[code5(u)].push_back(f);
     }
   }
   return z;
 }
 // Enumerate all (graph, scale, value) allowed by a single assigned neighbor.
 // Exact inverse affine lookup rather than comparing every pair of graphs.
 vector<Value> single(int i,int j) {
   auto &z=index(i,j); auto target=physical(j,i,a[j]);
   vector<Value> out;
   if(C[i][j].multi) {
     for(int l=1;l<17;l++)for(int d=0;d<17;d++) {
       M5 raw=affine(target,iv[l],m(-d*iv[l]));
       ++probes;auto it=z.find(code5(raw));if(it==z.end())continue;
       for(int f:it->second)out.push_back({f,l,d});
     }
   } else {
     for(int x=0;x<17;x++)for(int y=x+1;y<17;y++) {
       M5 v=submom(two_mom(x,y),target);assert(v[0]==1);
       int mean=v[1];auto c=center1(v);
       for(int l=1;l<17;l++) {
         M5 raw=affine(c,iv[l],0);
         ++probes;auto it=z.find(code5(raw));if(it==z.end())continue;
         for(int f:it->second)out.push_back({f,l,m(mean-l*C[i][j].mom[f][1])});
       }
     }
   }
   return out;
 }
 vector<State> options(int i,int depth) {
   vector<int> js;for(int j:ids)if(set[j])js.push_back(j);assert(!js.empty());
   int j=-1;vector<Value> v;
   // Choose the most restrictive distinct crossing, never drop any allowed state.
   std::set<V2> seen;
   for(int k:js) {
     V2 p=C[i][k].coord;int f=p[0]?p[0]:p[1];for(int &x:p)x=m(x*iv[f]);
     if(!seen.insert(p).second)continue;
     auto w=single(i,k);
     if(j<0||w.size()<v.size()){j=k;v=move(w);}
     if(v.empty())return {};
   }
   V2 p=C[i][j].coord;int k=-1;
   for(int z:js)if(dp(p,C[i][z].coord)){k=z;break;}
   vector<State> out;
   if(k<0) {
     // Once one graph is fixed, a global linear shear vanishing on its
     // line can set the free coefficient of the SECOND graph to zero.
     // All later free coefficients must be enumerated.
     int max_t=depth==1?1:17;
     const Subset *tr=nullptr;
     if(depth>=2)for(auto &u:subs[i])if(u.h==3){bool ok=true;for(int j:u.I)if(j!=i&&!set[j])ok=false;if(ok){tr=&u;break;}}
     for(auto w:v) {
       auto state=[&](int t){return State{w.f,w.l,p[0]?V2{m((w.d-p[1]*t)*iv[p[0]]),t}:V2{t,m(w.d*iv[p[1]])}};};
       int lo=0,hi=max_t-1;
       if(tr){
         // A free shear vanishes at the common crossing. In triple isolation
         // its square and higher powers multiply degree-three local moments,
         // hence each quintic equation is affine in the free parameter.
         a[i]=state(0);auto b0=subset_mom(*tr);
         a[i]=state(1);auto b1=subset_mom(*tr);
         int t=-1;bool ok=true;
         for(int j=1;j<=5;j++){int d=m(b1[j]-b0[j]);if(!d){if(b0[j])ok=false;}else{int r=m(-b0[j]*iv[d]);if(t>=0&&r!=t)ok=false;t=r;}}
         if(!ok)continue;if(t>=0)lo=hi=t;
       }
       for(int t=lo;t<=hi;t++){
         State b=state(t);bool ok=true;for(int u:js)if(u!=j&&!check(i,b,u)){ok=false;break;}
         if(ok)out.push_back(b);
       }
     }
   } else {
     V2 q=C[i][k].coord;int D=iv[dp(p,q)];auto target=physical(k,i,a[k]);
     // For a fixed graph and scale, determine admissible shear values at
     // the second independent crossing by exact direct moment tests.
     for(auto w:v)for(int z=0;z<17;z++) {
       auto h=affine(C[i][k].mom[w.f],w.l,z);++pairs;
       if(C[i][k].multi?h!=target:!actual2(sumom(h,target)))continue;
       State b{w.f,w.l,{m(D*(w.d*q[1]-p[1]*z)),m(D*(p[0]*z-w.d*q[0]))}};
       bool ok=true;for(int u:js)if(u!=j&&u!=k&&!check(i,b,u)){ok=false;break;}
       if(ok)out.push_back(b);
     }
   }
   states+=out.size();return out;
 }
 array<int,9> subset_mom(const Subset&v) {
   int degree=v.h+2;array<int,9>S{};
   for(int a=0;a<(int)v.I.size();a++){
     int i=v.I[a];auto &b=this->a[i];auto &g=(*cat[i])[b.f];
     for(int k=0;k<(int)base[i].size();k++){
       auto p=base[i][k];auto co=L[i].coord(p);int z=m(b.l*g.z[k]+val(b,co));
       int t=p[v.pivot],zp[9]{1},tp[9]{1};for(int j=1;j<=degree;j++){zp[j]=m(zp[j-1]*z);tp[j]=m(tp[j-1]*t);}
       for(int j=1;j<=degree;j++)S[j]+=v.w[a][k]*zp[j]*tp[degree-j];
     }
   }
   for(int&x:S)x=m(x);return S;
 }
 bool triple(int last) {
   for(auto &v:tris[last]){
     bool all=true;for(int i:v.I)if(!set[i])all=false;if(!all)continue;
     ++trichecks;int total=0;
     for(int a=0;a<3;a++){
       int i=v.I[a];auto &b=this->a[i];auto &g=(*cat[i])[b.f];
       for(int k=0;k<(int)base[i].size();k++){
         auto p=base[i][k];auto co=L[i].coord(p);int z=m(b.l*g.z[k]+val(b,co));
         total+=v.w[a][k]*pow5[z];
       }
     }
     for(auto e:v.cross){
       auto u=sumom(physical(e.i,e.j,a[e.i]),physical(e.j,e.i,a[e.j]));assert(actual2(u));
       int mu=m(u[1]*9),d=m(u[2]*9-mu*mu),r=1;while(r<17&&m(r*r)!=d)++r;assert(r<17);
       total+=e.w*(pow5[m(mu+r)]+pow5[m(mu-r)]);
     }
     if(m(total)){trifails++;return false;}
   }
   return true;
 }
 bool subset(int last) {
   // Products of all omitted plane equations kill every point except the
   // exclusive graphs when the chosen proper subset is concurrent.
   for(auto &v:subs[last]){
     bool all=true;for(int i:v.I)if(!set[i]){all=false;break;}if(!all)continue;
     ++subsetchecks;auto S=subset_mom(v);
     for(int j=1;j<=v.h+2;j++)if(S[j]){subsetfails++;return false;}
   }
   return true;
 }
 bool fastdfs(int depth) {
   if(++nodes>limit){cut=true;return true;}if(depth==n)return true;
   int best=-1;vector<State> opts;
   int priority=-1;vector<int> choices;
   for(int i:ids)if(!set[i]){
     map<V2,int> counts;
     for(int j:ids)if(set[j]&&C[i][j].multi){auto v=C[i][j].coord;int f=v[0]?v[0]:v[1];for(int&x:v)x=m(x*iv[f]);counts[v]++;}
     int score=0;for(auto [v,k]:counts)score=max(score,k);
     if(score>priority){priority=score;choices.clear();}if(score==priority)choices.push_back(i);
   }
   for(int i:choices){auto z=options(i,depth);if(z.empty())return false;if(best<0||z.size()<opts.size()){best=i;opts=move(z);}if(opts.size()==1)break;}
   assert(best>=0);set[best]=true;
   for(auto s:opts){a[best]=s;if(triple(best)&&subset(best)&&partial()&&fastdfs(depth+1))return true;}
   set[best]=false;return false;
 }
 bool fastsolve() {
   if(empty)return false;if(n<2)return true;if(!arc())return false;
   int i=*min_element(ids.begin(),ids.end(),[&](int a,int b){return count(live[a].begin(),live[a].end(),1)<count(live[b].begin(),live[b].end(),1);});
   int size=cat[i]->size(),hi=min(rootend,size);assert(0<=rootbegin&&rootbegin<=hi);
   int tested=0,skipped=0;
   cerr<<"root line="<<i<<" size="<<size<<" range="<<rootbegin<<":"<<hi<<"\n";
   set[i]=true;for(int f=rootbegin;f<hi;f++){
     if(!live[i][f]){skipped++;continue;}tested++;
     a[i]={f,1,{0,0}};if(partial()&&fastdfs(1))return true;
   }
   cerr<<"completed range="<<rootbegin<<":"<<hi<<" tested="<<tested<<" arc_pruned="<<skipped<<"\n";
   return false;
 }
};
#ifndef MULTISECANT_FAST_LIBRARY
int main(int argc,char**argv){
 prep();int start=argc>1?atoi(argv[1]):0,stop=argc>2?atoi(argv[2]):5;
 uint64_t limit=argc>3?atoll(argv[3]):1000000;lower=argc>4?atoi(argv[4]):7;
 assert(0<=start&&start<=stop&&stop<=5&&3<=lower&&lower<=10);if(argc>5)rootbegin=atoi(argv[5]);if(argc>6)rootend=atoi(argv[6]);
 string row;long long stat[5][5]{};uint64_t nodes=0,pairs=0,probes=0,states=0,removed=0,subsetchecks=0,subsetfails=0,trichecks=0,trifails=0;
 while(getline(cin,row)){
   istringstream s(row);int k,o;array<int,8>S;Mask mask;s>>k;for(int&u:S)s>>u;s>>mask>>o;
   assert(s&&__builtin_popcount(mask)==12);if(k<start||k>=stop)continue;
   array<P,14>U;for(int i=0;i<8;i++)U[i]={S[i]/17,S[i]%17,1};int ix=8;
   for(int d=0;d<18;d++)if(!(mask&(1u<<d)))U[ix++]=d==17?P{1,0,0}:P{m(-d),1,0};assert(ix==14);
   FastCSP C(U,limit);bool ok=C.fastsolve();nodes+=C.nodes;pairs+=C.pairs;probes+=C.probes;states+=C.states;removed+=C.removed;subsetchecks+=C.subsetchecks;subsetfails+=C.subsetfails;trichecks+=C.trichecks;trifails+=C.trifails;
   stat[k][0]++;stat[k][1]+=C.n<2;stat[k][2]+=!ok;stat[k][3]+=C.cut;stat[k][4]+=ok&&!C.cut;
   if(ok)cout<<row<<" high="<<C.n<<" nodes="<<C.nodes<<" cut="<<C.cut<<'\n';
 }
 for(int k=0;k<5;k++){cerr<<k;for(long long s:stat[k])cerr<<' '<<s;cerr<<'\n';}
 cerr<<"catalog="<<cache.size()<<" prefixes="<<prefixes<<" search nodes="<<nodes<<" pairs="<<pairs<<" probes="<<probes<<" states="<<states<<" removed="<<removed<<" subsetchecks="<<subsetchecks<<" subsetfails="<<subsetfails<<" trichecks="<<trichecks<<" trifails="<<trifails<<'\n';
}
#endif
