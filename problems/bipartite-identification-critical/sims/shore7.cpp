#define main bimodel_main
#include "bipartite_model.cpp"
#undef main
#include <map>
#include <string>
static vector<int> refine7(const vector<U>& nbr,const vector<int>&c,const vector<int>&d){
 int q=d.empty()?0:*max_element(d.begin(),d.end())+1;vector<vector<int>>sig(nbr.size(),vector<int>(q+1));
 for(size_t i=0;i<nbr.size();i++){sig[i][0]=c[i];for(U s=nbr[i];s;s&=s-1)sig[i][1+d[first(s)]]++;}
 auto sorted=sig;sort(sorted.begin(),sorted.end());sorted.erase(unique(sorted.begin(),sorted.end()),sorted.end());vector<int>ans;for(auto&v:sig)ans.push_back(lower_bound(sorted.begin(),sorted.end(),v)-sorted.begin());return ans;
}
static string canonical7(const vector<U>&row,const vector<U>&col){vector<int> r(row.size()),c(col.size());while(true){auto rr=refine7(row,r,c),cc=refine7(col,c,r);if(rr==r&&cc==c)break;r=move(rr);c=move(cc);}
 vector<vector<int>>groups;for(int i=0;i<(int)c.size();i++){if((int)groups.size()<=c[i])groups.resize(c[i]+1);groups[c[i]].push_back(i);}vector<int>order;string best;
 auto rec=[&](auto&&self,int g)->void{if(g==(int)groups.size()){
  string s;for(U x:row){U y=0;for(int i=0;i<(int)order.size();i++)if(x&bit(order[i]))y|=bit(i);s.push_back(char(y));}sort(s.begin(),s.end());if(best.empty()||s<best)best=move(s);return;}
  auto p=groups[g];do{order.insert(order.end(),p.begin(),p.end());self(self,g+1);order.resize(order.size()-p.size());}while(next_permutation(p.begin(),p.end()));};rec(rec,0);return best;
}
struct Search{
 int a=7,t=6,ms;vector<U>rows,cols,options;vector<unordered_set<string>>seen;vector<uint64_t>positive,negative,qualify,refuted,pending,timeout;uint64_t visited=0;int maxDepth=0;
 Search(int ms):ms(ms),cols(a),seen(36),positive(36),negative(36),qualify(36),refuted(36),pending(36),timeout(36){for(U x=1;x<bit(a);x++)if(pc(x)==2||pc(x)==3)options.push_back(x);}
 bool comparable(U x,U y){return (x&y)==x||(x&y)==y;}
 bool can_row(U x){for(int j=0;j<a;j++)if(x&bit(j))for(int i=0;i<j;i++)if(cols[i]==cols[j]&&!(x&bit(i)))return false;return true;}
 bool meets(){int b=rows.size();for(int i=0;i<a;i++){if(pc(cols[i])<2||pc(cols[i])>b-4)return false;for(int j=0;j<i;j++)if(comparable(cols[i],cols[j]))return false;}return true;}
 vector<U> N(){vector<U>n;for(U x:rows)n.push_back((bit(a)-1)^x);return n;}
 void report(string msg){cout<<msg<<" b="<<rows.size()<<" missing";for(U x:rows)cout<<" "<<x;cout<<endl;}
 int query(int aa,vector<U>n){BiModel m(aa,move(n),t,ms);return m.run();}
 bool safe_fold(vector<U>n){int b=n.size();vector<pair<int,int>>pairs;for(int i=0;i<a;i++)for(int j=i+1;j<a;j++)pairs.emplace_back(i,j);
 sort(pairs.begin(),pairs.end(),[&](auto p,auto q){auto score=[&](auto z){auto[i,j]=z;return 100*(b-pc(cols[i]|cols[j]))+2*b-pc(cols[i])-pc(cols[j]);};return score(p)>score(q);});
 for(auto[i,j]:pairs){vector<U>f;for(U x:n){U y=x;if(x&bit(j))y|=bit(i);y=(y&(bit(j)-1))|((y>>(j+1))<<j);f.push_back(y);}if(query(a-1,move(f))==0){cout<<"safe A pair "<<i<<","<<j<<" ";return true;}}
 for(int i=0;i<b;i++)for(int j=i+1;j<b;j++){auto f=n;f[i]|=f[j];f.erase(f.begin()+j);if(query(a,move(f))==0){cout<<"safe B pair "<<i<<","<<j<<" ";return true;}}return false;
 }
 void rec(){visited++;int b=rows.size();if(!seen[b].insert(canonical7(rows,cols)).second)return;maxDepth=max(maxDepth,b);
  if(b>=7){auto n=N();int r=query(a,n);if(r==1){positive[b]++;return;}if(r==0)negative[b]++;else{timeout[b]++;report("TIMEOUT original");}
   if(meets()){qualify[b]++;if(safe_fold(n)){refuted[b]++;report("REFUTED");}else{pending[b]++;report("ALL SAME-SHORE FOLDS NOT REFUTED");}}
  }
  if(visited%100000==0)cerr<<"progress "<<visited<<" depth="<<b<<" max="<<maxDepth<<endl;
  for(U x:options){bool ok=true;for(U y:rows)if(comparable(x,y)){ok=false;break;}if(!ok||!can_row(x))continue;
   rows.push_back(x);for(int j=0;j<a;j++)if(x&bit(j))cols[j]|=bit(b);rec();for(int j=0;j<a;j++)cols[j]&=~bit(b);rows.pop_back();}
 }
};
int main(int argc,char**argv){Search s(argc>1?atoi(argv[1]):10000);s.rec();cerr<<"visited "<<s.visited<<" maxDepth "<<s.maxDepth<<endl;for(int i=0;i<=s.maxDepth;i++)cerr<<"b="<<i<<" unique="<<s.seen[i].size()<<" positive="<<s.positive[i]<<" negative="<<s.negative[i]<<" qualifies="<<s.qualify[i]<<" refuted="<<s.refuted[i]<<" pending="<<s.pending[i]<<" timeouts="<<s.timeout[i]<<endl;return 0;}
