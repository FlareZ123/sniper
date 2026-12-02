#include <bits/stdc++.h>
// Exact p=3001 mixed masks, profile parity, and fixed-support cover search.
using namespace std;
using U=uint64_t;
struct Mask{
 array<U,12> x{};
 uint32_t sup=0;
 array<uint16_t,25> pts;
};
vector<Mask> masks;
vector<array<int,25>> bases;
vector<array<U,12>> blockm;
vector<vector<uint8_t>> cmp;
uint64_t nodes=0,cap=0,hist[31]{},dead=0,arc=0,sz=0;
vector<int> path;
int htarget=0;
bool covered(const array<U,12>&a,int x){return (a[x>>6]>>(x&63))&1;}
bool compat(int i,int j){
 int a=i/750,b=j/750,s=i%750,t=j%750;int delta=t-s;if(delta<0)delta+=750;
 return cmp[a][b*750+delta];
}
bool dfs(vector<int> P,array<U,12> used,const array<U,12>&target,int depth){
 ++nodes;++hist[depth];
 if(cap&&nodes>=cap){cerr<<"LIMIT nodes "<<nodes<<" hist";for(int k=0;k<=30;k++)if(hist[k])cerr<<" "<<k<<":"<<hist[k];cerr<<" dead "<<dead<<" arc "<<arc<<" sz "<<sz<<endl;exit(3);}
 if(nodes%1000000==0){cerr<<"nodes "<<nodes<<" depth "<<depth<<" path";for(int j:path)cerr<<" "<<j;cerr<<endl;}
 if(depth==htarget)return used==target;
 if((int)P.size()+depth<htarget){++sz;return false;}
 uint16_t cnt[750]; 
 int v=-1,lowest=INT_MAX;
 // Arc consistency: a remaining mask must be able to coexist with some
 // available mask covering each still-uncovered point (or cover it itself).
 while(true){
  fill(cnt,cnt+750,0);
  for(int j:P)for(int x:masks[j].pts)++cnt[x];
  v=-1;lowest=INT_MAX;
  for(int x=0;x<750;x++)if(covered(target,x)&&!covered(used,x)){
    if(!cnt[x]){++dead;return false;}
    if(cnt[x]<lowest){v=x;lowest=cnt[x];}
  }
  assert(v>=0);
  if(lowest==1||lowest>12)break;
  // Try the eight lowest-degree distinct points, in exact deterministic order.
  vector<pair<int,int>> low;
  for(int x=0;x<750;x++)if(covered(target,x)&&!covered(used,x)&&cnt[x]<=12)low.push_back({cnt[x],x});
  sort(low.begin(),low.end());
  if(low.size()>8)low.resize(8);
  bool changed=false;
  for(auto [c,x]:low){
    vector<int> opts;
    for(int j:P)if(covered(masks[j].x,x))opts.push_back(j);
    if(opts.empty()){++dead;return false;}
    auto e=remove_if(P.begin(),P.end(),[&](int i){
       if(covered(masks[i].x,x))return false;
       for(int j:opts)if(compat(i,j))return false;
       return true;
    });
    if(e!=P.end()){P.erase(e,P.end());changed=true;++arc;}
    if((int)P.size()+depth<htarget){++sz;return false;}
  }
  if(!changed)break;
 }
 // Branch on the least-covered point. Every exact cover chooses exactly one.
 vector<int> branch;
 for(int j:P)if(covered(masks[j].x,v))branch.push_back(j);
 for(int j:branch){
  vector<int> R;R.reserve(P.size());
  for(int i:P)if(compat(j,i))R.push_back(i);
  auto U=used;for(int z=0;z<12;z++)U[z]|=masks[j].x[z];
  path.push_back(j);
  if(dfs(move(R),U,target,depth+1))return true;
  path.pop_back();
 }
 return false;
}
uint32_t rot(uint32_t s,int k){return ((s<<k)|(s>>(30-k)))&((1u<<30)-1);}
bool canon(uint32_t s){for(int k=1;k<30;k++)if(rot(s,k)<s)return false;return true;}
void run(uint32_t active,int root=-1){
 htarget=__builtin_popcount(active);
 array<U,12> target{},used{};
 for(int x=0;x<750;x++)if(active>>(x%30)&1)target[x>>6]|=1ull<<(x&63);
 vector<int>P;
 for(int i=0;i<(int)masks.size();i++)if(!(masks[i].sup&~active)&&(root<0||(i/750>=root/750&&compat(root,i))))P.push_back(i);
 int size=P.size();
 nodes=dead=arc=sz=0;fill(hist,hist+31,0);path.clear();int d=0;
 if(root>=0){used=masks[root].x;path.push_back(root);d=1;}
 bool ok=dfs(P,used,target,d);
 cout<<"h "<<htarget<<" missing "<<(((1u<<30)-1)^active)<<" root "<<root<<" candidates "<<size<<" found "<<ok<<" nodes "<<nodes<<" dead "<<dead<<" arc "<<arc<<" size "<<sz<<" hist";
 for(int h=0;h<=30;h++)if(hist[h])cout<<" "<<h<<":"<<hist[h];
 cout<<endl;
 if(ok){cout<<"witness";for(int j:path)cout<<" "<<j;cout<<endl;exit(2);}
}
vector<int> powers(int a,int p){
    vector<int> v;int x=1;do{v.push_back(x);x=x*a%p;}while(x!=1);return v;
}
int modpow(int a,int k,int p){
    int x=1;for(;k;k>>=1,a=a*a%p)if(k&1)x=x*a%p;return x;
}
void build(){
    const int p=3001,g=14;
    for(int k=2;k*k<=p;k++)assert(p%k);
    vector<int> roots;for(int x=1;x<p;x++)if((x*x-x-1)%p==0)roots.push_back(x);
    assert((roots==vector<int>{123,2879}));
    int a=roots[0],b=roots[1];
    auto A=powers(a,p),B=powers(b,p),G=powers(g,p);
    auto H=powers(a*modpow(b,p-2,p)%p,p),K=powers(modpow(a,25,p),p);
    assert(A.size()==100&&B.size()==100&&H.size()==25&&K.size()==4&&G.size()==3000);
    vector<int> logg(p,-1);for(int i=0;i<3000;i++)logg[G[i]]=i;
    vector<int> reps;vector<bool> used(p);
    for(int x=1;x<p;x++)if(!used[x]){
        reps.push_back(x);for(int h:H)used[x*h%p]=true;
    }
    assert(reps.size()==120);
    set<array<int,25>> base_set;int good=0;
    for(int r:reps){
        vector<int> xs;
        set<int> seen;
        for(int t=0;t<25;t++){
            int x=(A[t]+r*B[t])%p;
            if(!x||!seen.insert(logg[x]%750).second)break;
            xs.push_back(logg[x]%750);
        }
        if(xs.size()!=25)continue;
        ++good;array<int,25> key;key.fill(750);
        for(int z:xs){
            array<int,25> q;for(int j=0;j<25;j++)q[j]=(xs[j]-z+750)%750;
            sort(q.begin(),q.end());key=min(key,q);
        }
        base_set.insert(key);
    }
    assert(good==98&&base_set.size()==49);
    bases.assign(base_set.begin(),base_set.end());
    int m=bases.size();
    masks.resize(m*750);cmp.assign(m,vector<uint8_t>(m*750,1));
    for(int i=0;i<m;i++)for(int j=0;j<m;j++)for(int x:bases[i])for(int y:bases[j])
        cmp[i][j*750+(x-y+750)%750]=0;
    set<array<U,12>> distinct;
    for(int t=0;t<m;t++)for(int s=0;s<750;s++){
        auto &q=masks[t*750+s];int k=0;
        for(int z:bases[t]){
            int x=(z+s)%750;q.pts[k++]=x;q.sup|=1u<<(x%30);q.x[x/64]|=1ull<<(x%64);
        }
        assert(k==25&&distinct.insert(q.x).second);
    }
    assert(distinct.size()==36750);
}
void profiles(){
    set<array<int,30>> distinct;
    for(const auto&B:bases)for(int s=0;s<30;s++){
        array<int,30> c{};for(int x:B)++c[(x+s)%30];distinct.insert(c);
    }
    assert(distinct.size()==1470);
    vector<uint32_t> par;
    vector<pair<uint32_t,int>> rows;
    const uint32_t all=(1u<<30)-1;
    set<uint32_t> supports;
    for(const auto&c:distinct){
        uint32_t sup=0,z=0;
        for(int j=0;j<30;j++){if(c[j])sup|=1u<<j;if(c[j]&1)z|=1u<<j;}
        assert(supports.insert(sup).second);
        int i=par.size();par.push_back(z);
        uint32_t co=all^sup;
        for(uint32_t t=co;;t=(t-1)&co){
            rows.push_back({all^t,i});if(!t)break;
        }
    }
    assert(rows.size()==13724160);
    sort(rows.begin(),rows.end());
    uint64_t tot[31]{},pass[31]{},mx[31]{};
    for(size_t i=0,j;i<rows.size();i=j){
        for(j=i+1;j<rows.size()&&rows[j].first==rows[i].first;j++);
        uint32_t S=rows[i].first;int h=__builtin_popcount(S);++tot[h];mx[h]=max(mx[h],uint64_t(j-i));
        uint32_t b[30]{};
        for(size_t k=i;k<j;k++){
            uint32_t u=par[rows[k].second];
            while(u){int x=31-__builtin_clz(u);if(b[x])u^=b[x];else{b[x]=u;break;}}
        }
        uint32_t u=S;while(u){int x=31-__builtin_clz(u);if(b[x])u^=b[x];else break;}
        if(!u)++pass[h];
    }
    for(int h=0;h<=30;h++){
        if(tot[h])cout<<h<<" sets "<<tot[h]<<" maxprofiles "<<mx[h]<<" mod2pass "<<pass[h]<<endl;
        if(h<=24)assert(pass[h]==0);
    }
    assert(tot[25]==142500&&pass[25]==210&&tot[26]==27405&&pass[26]==19740);
    cout<<"PASS no active support of size <=24"<<endl;
}
int main(int argc,char**argv){
    assert(argc>=2);build();
    if(string(argv[1])=="profiles"){profiles();return 0;}
    int h=atoi(argv[1]),begin=argc>2?atoi(argv[2]):0,end=argc>3?atoi(argv[3]):10000;
    cap=argc>4?stoull(argv[4]):0;
    assert(27<=h&&h<=30);
    uint32_t all=(1u<<30)-1;
    int m=bases.size();
    if(h==30){
        end=min(end,m);assert(0<=begin&&begin<end);
        for(int t=begin;t<end;t++)run(all,t*750);
    }else{
        vector<uint32_t> missing;int k=30-h;
        for(uint32_t s=(1u<<k)-1;s<(1u<<30);){
            if(canon(s))missing.push_back(s);
            uint32_t c=s&-s,r=s+c;s=(((r^s)>>2)/c)|r;
        }
        assert((h==27&&missing.size()==136)||(h==28&&missing.size()==15)||(h==29&&missing.size()==1));
        cout<<"supports "<<missing.size()<<endl;
        end=min(end,(int)missing.size());assert(0<=begin&&begin<end);
        for(int j=begin;j<end;j++)run(all^missing[j]);
    }
    cout<<"PASS h="<<h<<" cases ["<<begin<<","<<end<<")"<<endl;
}
