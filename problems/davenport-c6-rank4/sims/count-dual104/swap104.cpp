#include <bits/stdc++.h>
using namespace std;
using Key=array<uint16_t,12>;
struct Hash {size_t operator()(const Key &k)const noexcept {size_t h=0xcbf29ce484222325ULL;for(auto a:k){h^=a;h*=1099511628211ULL;}return h;}};
int A[625][625],S[625][5],D[625][625];
int encode(array<int,4> v){int x=0,b=1;for(int z:v){x+=(z%5+5)%5*b;b*=5;}return x;}
array<int,4> dec(int x){array<int,4>a{};for(auto&z:a){z=x%5;x/=5;}return a;}
void init(){for(int x=0;x<625;x++){auto v=dec(x);for(int y=0;y<625;y++){auto w=dec(y),a=v,d=v;for(int j=0;j<4;j++){a[j]+=w[j];d[j]-=w[j];}A[x][y]=encode(a);D[x][y]=encode(d);}for(int i=0;i<5;i++){auto a=v;for(int&z:a)z*=i;S[x][i]=encode(a);}}}
struct Span {array<int16_t,625> map;array<int,625> vals;int n=1;Span(){map.fill(-1);map[0]=0;vals[0]=0;}void append(int x){if(map[x]>=0)return;int n0=n;for(int k=1;k<5;k++)for(int j=0;j<n0;j++){int y=A[vals[j]][S[x][k]];map[y]=n;vals[n++]=y;}}};
Key norm(const Key& y){Span sp;Key k;for(int j=0;j<12;j++){sp.append(y[j]);k[j]=sp.map[y[j]];}return k;}
int vrank(const Key& y){Span sp;for(int a:y)sp.append(a);return sp.n==625?4:sp.n==125?3:sp.n==25?2:sp.n==5?1:0;}
vector<array<int,12>> perms(){vector<array<int,12>> p;array<int,3> rows={0,1,2};do{array<int,3> lm={1,2,3};do{for(int a=0;a<4;a++)for(int b=0;b<4;b++){int s[]={a,b,a^b};array<int,12> q;for(int j=0;j<12;j++)q[j]=4*rows[j/4]+((j%4?lm[j%4-1]:0)^s[j/4]);p.push_back(q);}}while(next_permutation(lm.begin(),lm.end()));}while(next_permutation(rows.begin(),rows.end()));return p;}
struct Row{Key y;array<vector<int>,12>d;int src,id;};
vector<Row> read(string file,int src){ifstream f(file);assert(f);string l;vector<Row> r;while(getline(f,l)){istringstream ss(l);Row a;a.src=src;a.id=r.size();string first;ss>>first;if(first=="Y"){for(auto&x:a.y)ss>>x;}else{a.y[0]=stoi(first);for(int j=1;j<12;j++)ss>>a.y[j];}for(int j=0;j<12;j++){int n;ss>>n;assert(n>0&&n<=625);for(int i=0;i<n;i++){int x;ss>>x;a.d[j].push_back(x);}assert(find(a.d[j].begin(),a.d[j].end(),a.y[j])!=a.d[j].end());}assert(ss);r.push_back(move(a));}return r;}
int diffrank(const Row& r){Span sp;for(int j=0;j<12;j++)for(int x:r.d[j])sp.append(D[x][r.y[j]]);return sp.n==625?4:sp.n==125?3:sp.n==25?2:sp.n==5?1:0;}
int rowrank(const vector<int>&d,int y){Span sp;for(int x:d)sp.append(D[x][y]);return sp.n==625?4:sp.n==125?3:sp.n==25?2:sp.n==5?1:0;}
int doubles(const Key& y){int n=0;for(int i=0;i<3;i++){map<int,int> c;for(int j=0;j<4;j++)c[y[4*i+j]]++;if(c.size()==2&&c.begin()->second==2)n++;}return n;}
int main(){init();auto p=perms();auto r=read("raw77/direct-domains77.txt",0);for(auto f:{pair{"rawone/case-01/direct-domains.out",1},pair{"rawzero/case-01/direct-domains.out",2}}){auto v=read(f.first,f.second);r.insert(r.end(),v.begin(),v.end());}assert(r.size()==1488);unordered_map<Key,int,Hash> lookup;vector<bool> excluded(r.size());int num=0;for(int i=0;i<(int)r.size();i++){auto&x=r[i];assert(vrank(x.y)==4);excluded[i]=diffrank(x)==1;num+=excluded[i];for(auto&q:p){Key z;for(int j=0;j<12;j++)z[j]=x.y[q[j]];auto k=norm(z);auto [it,ok]=lookup.emplace(k,i);if(!ok&&it->second!=i){cerr<<"DUP "<<i<<" "<<it->second<<"\n";return 1;}}}cerr<<"lookup size "<<lookup.size()<<" initially excluded "<<num<<"\n";
 // A known impossible singleton orbit prohibits the individual replacement creating it.
 for(int it=0;it<10;it++){int del=0,newex=0,miss=0,miss_low=0,miss_below=0;map<pair<int,int>,int> hist;for(int i=0;i<(int)r.size();i++){if(excluded[i])continue;auto&x=r[i];for(int j=0;j<12;j++){vector<int>d;for(int z:x.d[j]){Key y=x.y;y[j]=z;auto f=lookup.find(norm(y));if(f!=lookup.end()&&excluded[f->second]){del++;continue;}if(f==lookup.end()){miss++;int rr=vrank(y);miss_low+=rr<4;miss_below+=doubles(y)<2;hist[{rr,doubles(y)}]++;}d.push_back(z);}x.d[j]=move(d);assert(find(x.d[j].begin(),x.d[j].end(),x.y[j])!=x.d[j].end());}
 // This is a conservative filter. A reduced common-line domain can be passed to the projection classifier, but do not assume its shape here.
 }cerr<<"iter "<<it<<" removed "<<del<<" newex "<<newex<<" miss "<<miss<<" misslow "<<miss_low<<" missbelow "<<miss_below<<"\n";for(auto[a,c]:hist)cerr<<"miss rank,double "<<a.first<<","<<a.second<<" "<<c<<"\n";if(!del)break;}
 for(int i=0;i<(int)r.size();i++){if(excluded[i])continue;auto&x=r[i];int nc=0,nd=0;for(int j=0;j<12;j++){int a=rowrank(x.d[j],x.y[j]);nc+=a>0;nd+=a>1;}cout<<"remaining "<<x.src<<" "<<x.id<<" diff "<<diffrank(x)<<" varying "<<nc<<" noncollinear "<<nd<<" domains";for(auto&d:x.d)cout<<" "<<d.size();cout<<"\n";}
 ofstream out("swap104-domains.txt");for(int i=0;i<(int)r.size();i++){if(excluded[i])continue;auto&x=r[i];out<<x.src<<" "<<x.id<<" Y";for(int y:x.y)out<<" "<<y;for(auto&d:x.d){out<<" "<<d.size();for(int z:d)out<<" "<<z;}out<<"\n";}
 return 0;
}
