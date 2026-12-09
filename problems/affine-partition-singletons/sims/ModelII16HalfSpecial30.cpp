#define main sign_sieve_main
#include "ModelII16Fourier30.cpp"
#undef main
// Exact cover with mandatory primary and at-most-one secondary columns.
struct Cover{
 vector<int>L,R,U,D,C,S,row,sol;int n;uint64_t nodes=0;
 Cover(int n,int primary):n(n){L.resize(n+1);R.resize(n+1);U.resize(n+1);D.resize(n+1);C.resize(n+1);row.resize(n+1);S.assign(n+1,0);for(int i=0;i<=n;i++){L[i]=i?i-1:primary;R[i]=i<primary?i+1:0;U[i]=D[i]=C[i]=i;row[i]=-1;if(i>primary)L[i]=R[i]=i;}}
 void addrow(const vector<int>&cols,int k){int first=-1,last=-1;for(int c:cols){++c;assert(c>=1&&c<=n);int j=L.size();L.push_back(j);R.push_back(j);U.push_back(U[c]);D.push_back(c);C.push_back(c);row.push_back(k);D[U[c]]=j;U[c]=j;S[c]++;if(first<0)first=j;else{R[last]=j;L[j]=last;}last=j;}assert(first>=0);R[last]=first;L[first]=last;}
 void cover(int c){L[R[c]]=L[c];R[L[c]]=R[c];for(int i=D[c];i!=c;i=D[i])for(int j=R[i];j!=i;j=R[j]){U[D[j]]=U[j];D[U[j]]=D[j];--S[C[j]];}}
 void uncover(int c){for(int i=U[c];i!=c;i=U[i])for(int j=L[i];j!=i;j=L[j]){++S[C[j]];D[U[j]]=j;U[D[j]]=j;}L[R[c]]=c;R[L[c]]=c;}
 bool dfs(){++nodes;if(R[0]==0)return true;int c=R[0];for(int j=R[c];j!=0;j=R[j])if(S[j]<S[c]){c=j;if(S[c]<=1)break;}if(!S[c])return false;cover(c);for(int i=D[c];i!=c;i=D[i]){sol.push_back(row[i]);for(int j=R[i];j!=i;j=R[j])cover(C[j]);if(dfs())return true;for(int j=L[i];j!=i;j=L[j])uncover(C[j]);sol.pop_back();}uncover(c);return false;}
};
Inc targets;map<pair<int,int>,int>bd,dd;
bool secant(Key k){return k.w==2&&k.a==6;} // all four double bundles in the doubled row are secants
bool fixedkey(Key k){return k.w==1||secant(k);}
struct Result{uint64_t nodes=0;int nr=0;bool sat=false;};
Result solve(int id){
 // Build special point and plane columns first, all mandatory. Other points/planes secondary.
 array<int,4096>pc,qc;pc.fill(-1);qc.fill(-1);int n=0;
 for(int x=0;x<16;x++)for(int z=0;z<16;z++)if(T[z]){int i=(x*16+sq[x])*16+z;assert(targets.p[i/64]>>i%64&1);pc[i]=n++;}
 for(int x=0;x<16;x++)for(int z=0;z<16;z++)if(T[z]){int i=(x*16+sq[x])*16+z;assert(targets.q[i/64]>>i%64&1);qc[i]=n++;}assert(n==256);
 map<pair<int,int>,int>bc,dc;
 for(auto k:keys)if(fixedkey(k)){if(!bc.count({k.a,k.b}))bc[{k.a,k.b}]=n++;if(!dc.count({k.a,k.c}))dc[{k.a,k.c}]=n++;}assert(bc.size()==68&&dc.size()==68);int primary=n;
 for(int j=0;j<4096;j++)if((targets.p[j/64]>>j%64&1)&&pc[j]<0)pc[j]=n++;
 for(int j=0;j<4096;j++)if((targets.q[j/64]>>j%64&1)&&qc[j]<0)qc[j]=n++;assert(n==7680+136);
 // Verify the exact reduction: no omitted nonsecant bundle can meet a
 // trace-one parabola point or a full-split plane. Thus these columns are
 // compulsory in the subpartition of singles and doubled-row secants.
 for(int j=0;j<(int)keys.size();j++)if(!fixedkey(keys[j]))
  for(int e=0;e<16;e++)if(emask[j]>>e&1){auto&v=inc[j][e];for(int x=0;x<16;x++)for(int z=0;z<16;z++)if(T[z]){int i=(x*16+sq[x])*16+z;assert(!(v.p[i/64]>>i%64&1));assert(!(v.q[i/64]>>i%64&1));}}
 Cover X(n,primary);vector<pair<int,vector<int>>>rowmeta;
 for(int j=0;j<(int)keys.size();j++){
  auto k=keys[j];auto [a,b,c,w,tr]=k;if(!fixedkey(k)||w==1&&!patterns[id][j])continue;
  vector<int>E;for(int e=0;e<16;e++)if(emask[j]>>e&1)E.push_back(e);
  vector<vector<int>>col(E.size());for(int k=0;k<(int)E.size();k++){auto&v=inc[j][E[k]];for(int i=0;i<64;i++){U p=v.p[i],q=v.q[i];while(p){int z=__builtin_ctzll(p);p&=p-1;assert(pc[64*i+z]>=0);col[k].push_back(pc[64*i+z]);}while(q){int z=__builtin_ctzll(q);q&=q-1;assert(qc[64*i+z]>=0);col[k].push_back(qc[64*i+z]);}}assert(col[k].size()==32);}
  vector<int>cols{bc[{a,b}],dc[{a,c}]},es;
  function<void(int,int)>rec=[&](int k,int left){if(!left){X.addrow(cols,rowmeta.size());rowmeta.push_back({j,es});return;}for(int l=k;l+left<=(int)E.size();l++){cols.insert(cols.end(),col[l].begin(),col[l].end());es.push_back(E[l]);rec(l+1,left-1);es.pop_back();cols.resize(cols.size()-32);}};rec(0,w);
 }
 Result res;res.nr=rowmeta.size();assert(res.nr==953);res.sat=X.dfs();res.nodes=X.nodes;return res;
}

int main(int argc,char**argv){setup();ifstream f(argv[1],ios::binary);int ny,n;f.read((char*)&ny,4);f.read((char*)&n,4);keys.resize(ny);emask.resize(ny);for(int j=0;j<ny;j++){f.read((char*)&keys[j],5);f.read((char*)&emask[j],2);}patterns.resize(n,vector<uint8_t>(ny));for(auto&x:patterns)f.read((char*)x.data(),ny);assert(f.good());inc.resize(ny);for(int j=0;j<ny;j++){auto [a,b,c,w,tr]=keys[j];bd[{a,b}]=0;dd[{a,c}]=0;for(int e=0;e<16;e++)if(emask[j]>>e&1){inc[j][e]=incidence(keys[j],e);targets.join(inc[j][e]);}}int p=0,q=0;for(U x:targets.p)p+=__builtin_popcountll(x);for(U x:targets.q)q+=__builtin_popcountll(x);assert(p==3840&&q==3840&&bd.size()==148&&dd.size()==148);
 int lo=argc>2?atoi(argv[2]):0,hi=argc>3?atoi(argv[3]):n;assert(0<=lo&&lo<=hi&&hi<=n);uint64_t total=0,maxnodes=0;
 for(int id=lo;id<hi;id++){auto r=solve(id);cout<<"case "<<id<<" "<<(r.sat?"SAT":"UNSAT")<<" rows "<<r.nr<<" nodes "<<r.nodes<<endl;if(r.sat)return 10;total+=r.nodes;maxnodes=max(maxnodes,r.nodes);}
 cout<<"TOTAL "<<hi-lo<<" UNSAT nodes "<<total<<" maxnodes "<<maxnodes<<endl;
 if(lo==0&&hi==n)assert(n==134&&total==21150400&&maxnodes==538213);return 20;}
