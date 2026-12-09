#define COP_KERNEL_NO_MAIN
#include "cop_kernel_search.cpp"
using Mask=uint32_t;
vector<array<int,4>> distributions(int b) {
 vector<array<int,4>>ds;
 for(int a=1;a<=b-3;a++)for(int c=1;c<=b-a-2;c++)for(int d=1;d<=b-a-c-1;d++){
  array<int,4>counts={a,c,d,b-a-c-d},can=counts;
  for(int flip=0;flip<4;flip++)for(int sw=0;sw<2;sw++){
   array<int,4>t{};for(int z=0;z<4;z++){int q=z^flip;if(sw)q=((q&1)<<1)|(q>>1);t[q]=counts[z];}can=min(can,t);
  }
  if(can==counts)ds.push_back(counts);
 }
 return ds;
}
vector<vector<Mask>> blocks(const vector<Mask>&allowed,int count,int b) {
 vector<vector<Mask>> out;vector<Mask>v;Mask full=(Mask(1)<<b)-1;
 auto go=[&](auto&&self,int first,Mask un,Mask inter)->void{
  if((int)v.size()==count){if(un==full&&inter==0)out.push_back(v);return;}
  for(int i=first;i<(int)allowed.size();i++){v.push_back(allowed[i]);self(self,i,un|allowed[i],inter&allowed[i]);v.pop_back();}
 };go(go,0,0,full);return out;
}
G four_graph(const vector<int>&xy,const vector<Mask>&us,const vector<Mask>&vs) {
 int b=xy.size(),c=us.size()+vs.size(),n=4+b+c;G g;g.nb.resize(n);
 for(int v=0;v<n;v++){int p=v<4?0:(v<4+b?1:2),lo=p==0?0:(p==1?4:4+b),size=p==0?4:(p==1?b:c);g.nb[v]=((U(1)<<size)-1)<<lo;g.part.push_back(p);g.label.push_back(v);}
 auto edge=[&](int a,int d){g.nb[a]|=U(1)<<d;g.nb[d]|=U(1)<<a;};
 for(int r=0;r<b;r++){edge((xy[r]>>1)&1,4+r);edge(2+(xy[r]&1),4+r);}
 vector<Mask>cols=us;cols.insert(cols.end(),vs.begin(),vs.end());
 for(int j=0;j<c;j++){int start=j<(int)us.size()?0:2;edge(start,4+b+j);edge(start+1,4+b+j);for(int r=0;r<b;r++)if(cols[j]>>r&1)edge(4+r,4+b+j);}
 return g;
}
int main(int argc,char**argv){
 int b=argc>1?stoi(argv[1]):6,c=argc>2?stoi(argv[2]):6;double deadline=argc>3?stod(argv[3]):300;string prefix=argc>4?argv[4]:"four-core";
 auto start=chrono::steady_clock::now();uint64_t total=0;
 for(auto counts:distributions(b)){
  vector<int>xy;for(int z=0;z<4;z++)for(int k=0;k<counts[z];k++)xy.push_back(z);
  vector<Mask>allowed;for(Mask m=0;m<(Mask(1)<<b);m++){
   bool ok=true;for(int coord=0;coord<2;coord++){int patterns=0;for(int r=0;r<b;r++)patterns|=1<<(2*((xy[r]>>coord)&1)+((m>>r)&1));if(patterns!=15)ok=false;}if(ok)allowed.push_back(m);
  }
  cout<<"distribution "<<counts[0]<<","<<counts[1]<<","<<counts[2]<<","<<counts[3]<<" allowed "<<allowed.size()<<endl;
  for(int u=2;u<=c-2;u++){
   auto Ubs=blocks(allowed,u,b),Vbs=blocks(allowed,c-u,b);
   cout<<"blocksplit "<<u<<","<<c-u<<" possibilities "<<Ubs.size()<<" * "<<Vbs.size()<<endl;
   for(auto&us:Ubs)for(auto&vs:Vbs){total++;G g=four_graph(xy,us,vs);if(kernel(g).three){save(g,prefix+"-"+to_string(g.nb.size())+".json");cout<<"FOUND total "<<total<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<" ucols ";for(auto z:us)cout<<z<<",";cout<<" vcols ";for(auto z:vs)cout<<z<<",";cout<<endl;return 0;}
    if(total%10000==0){double elapsed=chrono::duration<double>(chrono::steady_clock::now()-start).count();cout<<"progress "<<total<<" seconds "<<elapsed<<endl;if(elapsed>deadline)return 2;}
   }
  }
 }
 cout<<"COMPLETE b "<<b<<" c "<<c<<" candidates "<<total<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
}
