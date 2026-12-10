// A third-layer exclusive path must omit all second-layer predecessors of the opposite arm.
using Q4=array<int,4>;
struct ThirdProfile {int S,lo,rows,cols;vector<Q4> pairs;};
struct Third {
 const PTable &PT;
 map<pair<int,int>,map<Q4,vector<vector<Q4>>>> profiles;
 map<array<int,9>,vector<I>> capcache;
 map<array<int,9>,vector<I>> sumcache;
 Third(const PTable& PT):PT(PT){}
 bool supported(int a,int b){return (a<=3&&b<=10)||(a==4&&b<=6)||(a==5&&b<=4)||(a==6&&b<=3);}
 const vector<vector<Q4>>& getprof(int a,int b,Q4 key){auto ab=make_pair(a,b);auto it=profiles.find(ab);if(it==profiles.end()){
  map<Q4,set<vector<Q4>>> tmp;vector<int> pat(b);function<void(int,int)> rec=[&](int k,int mn){if(k<b){for(int z=mn;z<(1<<a);z++){pat[k]=z;rec(k+1,z);}return;}int S=0,lo=a,rows=0,cols=0;vector<int> cnt(a),weight(a);for(int z:pat){int pop=__builtin_popcount((unsigned)z);S+=pop;lo=min(lo,pop);for(int i=0;i<a;i++)if(z>>i&1){cnt[i]++;weight[i]+=pop;}}for(int i=0;i<b;i++)for(int j=i+1;j<b;j++)cols|=(pat[i]&pat[j])==0;vector<Q4> pp;for(int i=0;i<a;i++)for(int j=i+1;j<a;j++){int c=0;for(int z:pat)c+=((z>>i&1)&&(z>>j&1));rows|=c==0;Q4 v{cnt[i]-c,cnt[j]-c,weight[j],weight[i]};Q4 w{v[1],v[0],v[3],v[2]};pp.push_back(min(v,w));}sort(pp.begin(),pp.end());tmp[{S,lo,rows,cols}].insert(move(pp));};rec(0,1);auto &z=profiles[ab];for(auto &[k,s]:tmp)z[k]=vector<vector<Q4>>(s.begin(),s.end());it=profiles.find(ab);
 }return it->second[key];}
 const vector<I>& paircaps(int own,int opp,int a,int b,int k,Q4 z){array<int,9> key{own,opp,a,b,k,z[0],z[1],z[2],z[3]};auto it=capcache.find(key);if(it!=capcache.end())return it->second;auto &out=capcache[key];out.resize(k*a*b+1);int X=own-1-b,Y=opp-a-k;assert(X>=0&&Y>=0);int u=z[0],w=z[1];for(int i=0;i<=k;i++)for(int j=0;i+j<=k;j++){int cost=i*z[2]+j*z[3];assert(cost<(int)out.size());I cap=0;for(int x=0;x<=X;x++)for(int y=0;y<=Y;y++)cap=max(cap,(1+u+I(u)*i*PT.G[x][y])*(1+w+I(w)*j*PT.G[X-x][Y-y]));out[cost]=max(out[cost],cap);}for(int d=1;d<(int)out.size();d++)out[d]=max(out[d],out[d-1]);return out;}
 const vector<I>& bound(int own,int opp,int a,int b,int k,Q4 z){array<int,9> key{own,opp,a,b,k,z[0],z[1],z[2],z[3]};auto it=sumcache.find(key);if(it!=sumcache.end())return it->second;auto &out=sumcache[key];out.resize(k*z[0]+1);auto &pp=getprof(a,b,z);assert(!pp.empty());for(auto &pr:pp){vector<I> s(out.size());for(auto pair:pr){auto &v=paircaps(own,opp,a,b,k,pair);for(size_t d=0;d<s.size();d++)s[d]+=v[d];}for(size_t d=0;d<s.size();d++)out[d]=max(out[d],s[d]);}return out;}
};
Third* THIRD=nullptr;
