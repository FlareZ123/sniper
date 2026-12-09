#define main sign_sieve_main
#include "ModelII16Fourier30.cpp"
#undef main
struct Cover{
 vector<int>L,R,U,D,C,S,row,sol;int n;uint64_t nodes=0;
 Cover(int n):n(n){L.resize(n+1);R.resize(n+1);U.resize(n+1);D.resize(n+1);C.resize(n+1);row.resize(n+1);S.assign(n+1,0);for(int i=0;i<=n;i++){L[i]=i?i-1:n;R[i]=i<n?i+1:0;U[i]=D[i]=C[i]=i;row[i]=-1;}}
 void addrow(const vector<int>&cols,int k){int first=-1,last=-1;for(int c:cols){++c;assert(c>=1&&c<=n);int j=L.size();L.push_back(j);R.push_back(j);U.push_back(U[c]);D.push_back(c);C.push_back(c);row.push_back(k);D[U[c]]=j;U[c]=j;S[c]++;if(first<0)first=j;else{R[last]=j;L[j]=last;}last=j;}assert(first>=0);R[last]=first;L[first]=last;}
 void cover(int c){L[R[c]]=L[c];R[L[c]]=R[c];for(int i=D[c];i!=c;i=D[i])for(int j=R[i];j!=i;j=R[j]){U[D[j]]=U[j];D[U[j]]=D[j];--S[C[j]];}}
 void uncover(int c){for(int i=U[c];i!=c;i=U[i])for(int j=L[i];j!=i;j=L[j]){++S[C[j]];D[U[j]]=j;U[D[j]]=j;}L[R[c]]=c;R[L[c]]=c;}
 bool dfs(){++nodes;if(R[0]==0)return true;int c=R[0];for(int j=R[c];j!=0;j=R[j])if(S[j]<S[c]){c=j;if(S[c]<=1)break;}if(!S[c])return false;cover(c);for(int i=D[c];i!=c;i=D[i]){sol.push_back(row[i]);for(int j=R[i];j!=i;j=R[j])cover(C[j]);if(dfs())return true;for(int j=L[i];j!=i;j=L[j])uncover(C[j]);sol.pop_back();}uncover(c);return false;}
};
Inc targets;map<pair<int,int>,int>bd,dd;
struct Result{bool sat=false;uint64_t nodes=0;int nr=0;};
Result solvefixed(int id,const vector<pair<int,int>>&fixed){Inc I;set<pair<int,int>>B0,D0;for(auto [j,e]:fixed){assert(keys[j].w==1&&patterns[id][j]&&(emask[j]>>e&1));assert(I.disjoint(inc[j][e]));I.join(inc[j][e]);assert(B0.insert({keys[j].a,keys[j].b}).second);assert(D0.insert({keys[j].a,keys[j].c}).second);}assert(fixed.size()==56);
 array<int,4096>pc,qc;pc.fill(-1);qc.fill(-1);int n=0;for(int j=0;j<4096;j++)if((targets.p[j/64]>>j%64&1)&&!(I.p[j/64]>>j%64&1))pc[j]=n++;assert(n==2880);for(int j=0;j<4096;j++)if((targets.q[j/64]>>j%64&1)&&!(I.q[j/64]>>j%64&1))qc[j]=n++;assert(n==5760);
 map<pair<int,int>,int>bc,dc;for(auto [p,j]:bd)if(!B0.count(p))bc[p]=n++;for(auto [p,j]:dd)if(!D0.count(p))dc[p]=n++;assert(n==5916);Cover X(n);vector<pair<int,vector<int>>>rowmeta;
 for(int j=0;j<(int)keys.size();j++){auto [a,b,c,w,tr]=keys[j];if(w==1||w==3&&!patterns[id][j])continue;assert(bc.count({a,b})&&dc.count({a,c}));vector<int>E;for(int e=0;e<16;e++)if((emask[j]>>e&1)&&I.disjoint(inc[j][e]))E.push_back(e);if((int)E.size()<w)continue;
 vector<vector<int>>col(E.size());for(int k=0;k<(int)E.size();k++){auto&v=inc[j][E[k]];for(int i=0;i<64;i++){U p=v.p[i],q=v.q[i];while(p){int z=__builtin_ctzll(p);p&=p-1;assert(pc[64*i+z]>=0);col[k].push_back(pc[64*i+z]);}while(q){int z=__builtin_ctzll(q);q&=q-1;assert(qc[64*i+z]>=0);col[k].push_back(qc[64*i+z]);}}assert(col[k].size()==32);}
 vector<int>cols{bc[{a,b}],dc[{a,c}]},es;
 function<void(int,int)>rec=[&](int k,int left){if(!left){X.addrow(cols,rowmeta.size());rowmeta.push_back({j,es});return;}for(int l=k;l+left<=(int)E.size();l++){cols.insert(cols.end(),col[l].begin(),col[l].end());es.push_back(E[l]);rec(l+1,left-1);es.pop_back();cols.resize(cols.size()-32);}};rec(0,w);
 }
 bool ok=X.dfs();if(ok){cout<<"WITNESS "<<id<<"\n";for(auto [j,e]:fixed)cout<<j<<":"<<e<<" ";for(int r:X.sol){auto [j,es]=rowmeta[r];for(int e:es)cout<<j<<":"<<e<<" ";}cout<<endl;}
 return {ok,X.nodes,(int)rowmeta.size()};
}
int main(int argc,char**argv){setup();ifstream f(argv[1],ios::binary);int ny,n;f.read((char*)&ny,4);f.read((char*)&n,4);keys.resize(ny);emask.resize(ny);for(int j=0;j<ny;j++){f.read((char*)&keys[j],5);f.read((char*)&emask[j],2);}patterns.resize(n,vector<uint8_t>(ny));for(auto&x:patterns)f.read((char*)x.data(),ny);assert(f.good());inc.resize(ny);for(int j=0;j<ny;j++){auto [a,b,c,w,tr]=keys[j];bd[{a,b}]=0;dd[{a,c}]=0;for(int e=0;e<16;e++)if(emask[j]>>e&1){inc[j][e]=incidence(keys[j],e);targets.join(inc[j][e]);}}int p=0,q=0;for(U x:targets.p)p+=__builtin_popcountll(x);for(U x:targets.q)q+=__builtin_popcountll(x);assert(p==3776&&q==3776&&bd.size()==134&&dd.size()==134);
 ifstream in(argv[2]);string line;int lo=argc>3?atoi(argv[3]):0,hi=argc>4?atoi(argv[4]):INT_MAX;int id,index=0;uint64_t total=0;int count=0,maxrows=0;while(getline(in,line)){if(index>=hi)break;int k=index++;if(k<lo)continue;istringstream ss(line);ss>>id;vector<pair<int,int>>fixed;string z;while(ss>>z){auto j=z.find(':');fixed.push_back({stoi(z.substr(0,j)),stoi(z.substr(j+1))});}auto r=solvefixed(id,fixed);total+=r.nodes;count++;maxrows=max(maxrows,r.nr);cout<<"case "<<k<<" pattern "<<id<<" "<<(r.sat?"SAT":"UNSAT")<<" rows "<<r.nr<<" nodes "<<r.nodes<<endl;if(r.sat)return 10;}
 cout<<"TOTAL "<<count<<" UNSAT nodes "<<total<<" maxrows "<<maxrows<<endl;if(lo==0&&hi==2518)assert(count==2518&&total==4672&&maxrows==2454);return 20;}
