// Independent exact small-threshold certificate for mixed two-/three-a codes.
// C++17; no external libraries. Recompute Sardinas-Patterson for every branch.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <string>
#include <vector>
using namespace std;
struct Word { string w; int score; };
struct Solver {
  vector<Word> words;
  vector<vector<int>> groups;
  vector<int> selected;
  vector<string> suffixes;
  vector<vector<int>> pair_rem, suffix_rem;
  uint64_t nodes=0, tests=0;
  int cap;
  static string bs(int n){return string(n,'b');}
  int remainder(const string &x,const string &y) {
    if(x==y) return -2;
    if(x.size()>y.size()) return remainder(y,x);
    if(y.compare(0,x.size(),x)!=0) return -1;
    string z=y.substr(x.size());
    if(z.find('a')==string::npos) return -2; // b is fixed
    auto it=find(suffixes.begin(),suffixes.end(),z);
    assert(it!=suffixes.end());
    return int(it-suffixes.begin());
  }
  void prepare(){
    for(auto &w:words) for(size_t j=1;j<w.w.size();++j){
      string z=w.w.substr(j);
      if(z.find('a')!=string::npos && find(suffixes.begin(),suffixes.end(),z)==suffixes.end()) suffixes.push_back(z);
    }
    int N=words.size(),M=suffixes.size();
    pair_rem.assign(N,vector<int>(N)); suffix_rem.assign(M,vector<int>(N));
    for(int i=0;i<N;i++)for(int j=0;j<N;j++)pair_rem[i][j]=remainder(words[i].w,words[j].w);
    for(int i=0;i<M;i++)for(int j=0;j<N;j++)suffix_rem[i][j]=remainder(suffixes[i],words[j].w);
  }
  bool ud(){
    ++tests;
    vector<unsigned char> seen(suffixes.size(),0);
    vector<int> q;
    auto add=[&](int r){if(r==-2)return false; if(r>=0&&!seen[r]){seen[r]=1;q.push_back(r);}return true;};
    for(size_t i=0;i<selected.size();i++)for(size_t j=0;j<i;j++)if(!add(pair_rem[selected[i]][selected[j]]))return false;
    for(size_t h=0;h<q.size();h++)for(int v:selected)if(!add(suffix_rem[q[h]][v]))return false;
    return true;
  }
  bool rec(vector<vector<int>> g,int score){
    ++nodes;
    if(score>cap){cerr<<"COUNTEREXAMPLE score="<<score<<" cap="<<cap<<"\n";for(int v:selected)cerr<<words[v].w<<"\n";return false;}
    // Filter only via exact SP, no incremental closure reuse.
    int upper=score;
    vector<vector<int>> h;
    for(auto &a:g){
      vector<int> b; int mx=0;
      for(int v:a){selected.push_back(v);bool ok=ud();selected.pop_back();if(ok){b.push_back(v);mx=max(mx,words[v].score);}}
      if(!b.empty()){upper+=mx;h.push_back(move(b));}
    }
    if(upper<=cap)return true;
    assert(!h.empty());
    size_t i=0;
    for(size_t j=1;j<h.size();j++)if(h[j].size()<h[i].size())i=j;
    auto b=move(h[i]);h.erase(h.begin()+i);
    // Words with the same trimmed core cannot coexist, so choose zero or one.
    for(int v:b){selected.push_back(v);if(!rec(h,score+words[v].score))return false;selected.pop_back();}
    return rec(h,score);
  }
  bool solve(int S,int p,int q){
    bool marker=p>=0; int t=marker?p+q:S+1;
    cap=0;for(int s=0;s<t&&s<=S;s++)cap+=S-s+1;
    words.push_back({"b",0}); selected.push_back(0);
    if(marker){selected.push_back(words.size());words.push_back({bs(p)+"a"+bs(q),0});}
    for(int s=0;s<=S && s<t;s++){
      vector<int> g;
      for(int i=0;i+s<=S;i++)for(int j=0;i+s+j<=S;j++){
        g.push_back(words.size());words.push_back({bs(i)+"a"+bs(s)+"a"+bs(j),S-i-s-j+1});
      }groups.push_back(move(g));
    }
    for(int x=0;x<=S;x++)for(int y=0;x+y<=S;y++){
      vector<int> g;
      for(int i=0;i+x+y<=S;i++){
        int j=S-i-x-y;
        g.push_back(words.size());words.push_back({bs(i)+"a"+bs(x)+"a"+bs(y)+"a"+bs(j),1});
      }groups.push_back(move(g));
    }
    prepare();assert(ud());
    bool ok=rec(groups,0);
    cout<<"S="<<S<<" p="<<p<<" q="<<q<<" cap="<<cap<<" nodes="<<nodes<<" tests="<<tests<<" "<<(ok?"PASS":"FAIL")<<endl;
    return ok;
  }
};
int main(){
  uint64_t nodes=0,tests=0;int cases=0;
  for(int s=0;s<=4;s++){
    Solver a;if(!a.solve(s,-1,-1))return 1;nodes+=a.nodes;tests+=a.tests;++cases;
    for(int p=1;p<=s;p++)for(int q=p;p+q<=s;q++){
      Solver b;if(!b.solve(s,p,q))return 1;nodes+=b.nodes;tests+=b.tests;++cases;
    }
  }
  cout<<"TOTAL cases="<<cases<<" nodes="<<nodes<<" tests="<<tests<<" PASS\n";
}
