#include<bits/stdc++.h>
using namespace std;using U=uint64_t;using Row=array<U,4>;const U ALL=(1ULL<<40)-1;
vector<U>S2,S3,S4,reps;unordered_set<U>u3,u4;unordered_map<U,vector<Row>> cache;
vector<Row>& parts(U c){auto it=cache.find(c);if(it!=cache.end())return it->second;vector<U> o;for(U x:S2)if(!(x&c))o.push_back(x);vector<Row> rr;for(int i=0;i<(int)o.size();i++)for(int j=i+1;j<(int)o.size();j++){U a=o[i],b=o[j];if(a&b)continue;U ab=a|b;for(int k=j+1;k<(int)o.size();k++){U d=o[k];if(ab&d)continue;U z=ALL^(c|ab|d);if(u3.count(z))rr.push_back({z,a,b,d});}}return cache.emplace(c,move(rr)).first->second;}
vector<Row> rows(U c,int i){vector<Row> rr;for(auto p:parts(c)){array<U,3>x{p[1],p[2],p[3]};do{Row r;int k=0;for(int j=0;j<4;j++)r[j]=j==i?p[0]:x[k++];rr.push_back(r);}while(next_permutation(x.begin(),x.end()));}return rr;}
array<vector<Row>,4> rs;array<int,4> order;
bool dfs(int k,Row used){if(k==4){for(U x:used)if(!u4.count(ALL^x))return false;return true;}int i=order[k];for(auto r:rs[i]){bool ok=1;for(int j=0;j<4;j++)if(r[j]&used[j]){ok=0;break;}if(!ok)continue;Row nu;for(int j=0;j<4;j++){nu[j]=r[j]|used[j];if(k==3&&!u4.count(ALL^nu[j])){ok=0;break;}}if(ok&&dfs(k+1,nu))return true;}return false;}
bool solve(const Row&cs){for(int i=0;i<4;i++){rs[i]=rows(cs[i],i);if(rs[i].empty())return false;order[i]=i;}sort(order.begin(),order.end(),[](int a,int b){return rs[a].size()<rs[b].size();});return dfs(0,{});}
int main(int argc,char**argv){assert(argc==2);ifstream f(argv[1]);int a,b,c,d;f>>a>>b>>c>>d;S2.resize(a);S3.resize(b);S4.resize(c);reps.resize(d);for(auto&v:{&S2,&S3,&S4,&reps})for(U&x:*v)f>>x;assert(f&&a==12480&&b==19240&&c==20800&&d==3);u3.insert(S3.begin(),S3.end());u4.insert(S4.begin(),S4.end());
for(U c0:reps){auto nrow=parts(c0).size();cout<<"c0 "<<c0<<" row parts "<<nrow<<endl;if(!nrow)continue;
vector<U> dis;for(U c:S4)if(!(c&c0))dis.push_back(c);cout<<"disjoint "<<dis.size()<<endl;long long np=0;for(U c1:dis){U f=c0|c1;for(U c2:dis){if(c2<c1||c2&f)continue;U c3=ALL^(f|c2);if(c3<c2||!u4.count(c3))continue;np++;if(solve({c0,c1,c2,c3})){cout<<"FOUND\n";return 1;}}}cout<<"NONE "<<np<<endl;}
cout<<"NO SUPPORT ARRAY\n";
}
