#define main unsigned_census_main
#include "rank4_full_min_agent50.cpp"
#undef main
struct Signed{
 Model M;vector<int> ts,plus;vector<U> planes3,planes2;vector<pair<U,U>> normals;
 set<vector<int>>&sigs;I &assign,&inval,&positive_fail,&passed,&failed;
 Signed(set<vector<int>>&s,I&a,I&b,I&c,I&d,I&e):sigs(s),assign(a),inval(b),positive_fail(c),passed(d),failed(e){
  M=init();assert(M.D);int Rn=M.rs.size();for(int i=0;i<40;i++)if(cnt[i])ts.push_back(i);plus.resize(ts.size());
  for(int i=0;i<(int)ts.size();i++)for(int j=i+1;j<(int)ts.size();j++)for(int k=j+1;k<(int)ts.size();k++){A v=normal(types[ts[i]],types[ts[j]],types[ts[k]]);if(v==A{})continue;U p=0,m=0;for(int t:ts){int z=dot(v,types[t]);if(z>0)p|=U(1)<<t;else if(z<0)m|=U(1)<<t;}if(p>m)swap(p,m);if(find(normals.begin(),normals.end(),make_pair(p,m))==normals.end())normals.emplace_back(p,m);}
  vector<int> order(Rn);iota(order.begin(),order.end(),0);planes3=plane_masks(M,order,true);
  for(int i=0;i<Rn;i++)for(int j=i+1;j<Rn;j++){U mask=0;for(int k=0;k<Rn;k++)if(normal(M.rs[i].coef,M.rs[j].coef,M.rs[k].coef)==A{})mask|=U(1)<<k;if(find(planes2.begin(),planes2.end(),mask)==planes2.end())planes2.push_back(mask);}
 }
 bool pos(){U a=0,b=0;for(int j=0;j<(int)ts.size();j++){int i=ts[j];if(plus[j])a|=U(1)<<i;if(plus[j]<cnt[i])b|=U(1)<<i;}for(auto [p,m]:normals)if(!((a&p)|(b&m))||!((a&m)|(b&p)))return false;return true;}
 bool cost(const vector<int>&ds){int Rn=M.rs.size();vector<I> v(Rn),p(Rn);I tot=0,target=LIMIT*unit;for(int i=0;i<Rn;i++){v[i]=CS[N][M.rs[i].h][ds[i]];assert(v[i]>0);p[i]=P(M.rs[i].h,ds[i]);tot+=v[i];}if(tot<=target)return true;for(int i=0;i<Rn;i++)if(tot-v[i]+p[i]<=target)return true;for(U m:planes2)if(2*unit+tot-sum_mask(v,m)<=target)return true;for(U m:planes3)if(3*unit+tot-sum_mask(v,m)<=target)return true;return false;}
 void signature(){vector<int> par(1<<N);iota(par.begin(),par.end(),0);auto root=[&](int x){while(par[x]!=x){par[x]=par[par[x]];x=par[x];}return x;};
  for(auto&r:M.rs){int a=0,b=0,k=0;for(int j=0;j<(int)ts.size();j++){int t=ts[j];for(int c=0;c<cnt[t];c++){int z=r.val[t]*(c<plus[j]?1:-1);if(z>0)a|=1<<k;else if(z<0)b|=1<<k;k++;}}assert(k==N&&a&&b);int rest=((1<<N)-1)^a^b;for(int j=rest;;j=(j-1)&rest){par[root(a|j)]=root(b|j);if(!j)break;}}
  vector<array<int,26>> f(1<<N);for(int i=0;i<(1<<N);i++)f[root(i)][__builtin_popcount((unsigned)i)]++;map<array<int,26>,int> freq;for(auto&c:f)if(any_of(c.begin(),c.end(),[](int z){return z;}))freq[c]++;vector<int> key;for(auto&kv:freq){key.push_back(kv.second);for(int k=0;k<=N;k++)key.push_back(kv.first[k]);}sigs.insert(move(key));
 }
 void rec(int j){if(j<(int)ts.size()){int m=cnt[ts[j]];for(int x=0;x<=m;x++){if(j==0&&2*x>m)continue;plus[j]=x;rec(j+1);}return;}assign++;vector<int> ds;for(auto&r:M.rs){int d=0;for(int k=0;k<(int)ts.size();k++)d+=r.val[ts[k]]*(2*plus[k]-cnt[ts[k]]);d=abs(d);if(d==r.h){inval++;return;}ds.push_back(d);}if(!pos()){positive_fail++;return;}if(cost(ds)){passed++;return;}failed++;signature();}
};
int main(int argc,char**argv){assert(argc>=4);N=atoi(argv[1]);assert(N>=7&&N<=25);if(argc>4)LIMIT=atoi(argv[4]);read_costs();setup();
 set<vector<int>> sigs;I assign=0,inval=0,posfail=0,passed=0,failed=0,profiles=0;ifstream f(argv[2]);assert(f);int n;while(f>>n){assert(n==N);for(int&i:cnt)f>>i;assert(accumulate(cnt.begin(),cnt.end(),0)==N);Signed m(sigs,assign,inval,posfail,passed,failed);m.rec(0);profiles++;}assert(assign==inval+posfail+passed+failed);ofstream o(argv[3]);for(auto&v:sigs){for(int x:v)o<<x<<' ';o<<'\n';}cout<<"N "<<N<<" profiles "<<profiles<<" assignments "<<assign<<" one-sided "<<inval<<" positive fail "<<posfail<<" pass "<<passed<<" residual "<<failed<<" signatures "<<sigs.size()<<endl;
}
