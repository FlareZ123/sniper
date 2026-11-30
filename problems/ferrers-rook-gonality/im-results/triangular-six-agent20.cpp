#include <algorithm>
#include <atomic>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <mutex>
#include <thread>
#include <vector>
using namespace std;
struct Search {
  int side, cap, n; vector<pair<int,int>> cells; vector<vector<int>> adj;
  atomic<int> next{1}; atomic<bool> found{false}; mutex out;
  struct Stats { uint64_t tested=0, first_survive=0, all_survive=0; };
  vector<Stats> jobs;
  Search(int s,int d):side(s),cap(d){
    for(int y=1;y<=s;y++)for(int x=1;x+y<=s+1;x++)cells.emplace_back(x,y);
    n=cells.size();adj.resize(n);jobs.resize(cap+1);
    for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(i!=j&&(cells[i].first==cells[j].first||cells[i].second==cells[j].second))adj[i].push_back(j);
  }
  uint64_t burn(const vector<int>& D,int z) const {
    int rem[64],q[64],head=0,tail=0;for(int i=0;i<n;i++)rem[i]=D[i];
    uint64_t seen=uint64_t(1)<<z;q[tail++]=z;
    while(head<tail){int v=q[head++];for(int u:adj[v])if(!(seen&(uint64_t(1)<<u))&&--rem[u]<0){seen|=uint64_t(1)<<u;q[tail++]=u;}}
    return seen;
  }
  bool full_rank_one(const vector<int>& D) const {
    uint64_t all=(uint64_t(1)<<n)-1;
    for(int z=0;z<n;z++)if(D[z]==0){
      vector<int>E=D;
      while(E[z]==0){
        uint64_t burned=burn(E,z);if(burned==all)return false;
        for(int v=0;v<n;v++){
          int cross=0;bool b=(burned>>v)&1;
          for(int u:adj[v])if(bool((burned>>u)&1)!=b)cross++;
          E[v]+=b?cross:-cross;
          if(E[v]<0)abort();
        }
      }
    }
    return true;
  }
  void leaf(vector<int>&D,Stats&st){
    st.tested++;uint64_t all=(uint64_t(1)<<n)-1;int first=-1;
    for(int z=1;z<n;z++)if(D[z]==0){first=z;break;}
    if(first>=0&&burn(D,first)==all)return;
    st.first_survive++;
    for(int z=first+1;z<n;z++)if(D[z]==0&&burn(D,z)==all)return;
    st.all_survive++;
    if(full_rank_one(D)){
      found=true;lock_guard<mutex>lock(out);cout<<"WITNESS degree="<<cap<<" divisor=";
      for(int x:D)cout<<x<<',';cout<<endl;
    }
  }
  void enumerate(int pos,int left,vector<int>&D,Stats&st){
    if(found.load(memory_order_relaxed))return;
    if(pos==n-1){D[pos]=left;leaf(D,st);return;}
    for(int x=0;x<=left;x++){D[pos]=x;enumerate(pos+1,left-x,D,st);}
  }
  void worker(){
    for(;;){int root=next.fetch_add(1);if(root>cap||found.load())return;
      vector<int>D(n);D[0]=root;auto start=chrono::steady_clock::now();
      enumerate(1,cap-root,D,jobs[root]);
      lock_guard<mutex>lock(out);auto st=jobs[root];
      cout<<"root="<<root<<" tested="<<st.tested<<" first_survive="<<st.first_survive<<" all_survive="<<st.all_survive<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
    }
  }
  void run(int threads){
    if(n>=64)abort();cout<<"side="<<side<<" vertices="<<n<<" cap="<<cap<<" threads="<<threads<<endl;
    vector<thread>pool;for(int i=0;i<threads;i++)pool.emplace_back([this]{worker();});for(auto&t:pool)t.join();
    Stats sum;for(auto st:jobs){sum.tested+=st.tested;sum.first_survive+=st.first_survive;sum.all_survive+=st.all_survive;}
    cout<<"COMPLETE found="<<found.load()<<" tested="<<sum.tested<<" first_survive="<<sum.first_survive<<" all_survive="<<sum.all_survive<<endl;
  }
};
int main(int argc,char**argv){int side=argc>1?atoi(argv[1]):6;int cap=argc>2?atoi(argv[2]):side*(side-1)/2-1;int threads=argc>3?atoi(argv[3]):4;Search(side,cap).run(threads);}
